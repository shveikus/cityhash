require 'mkmf'

cxx = ENV['CXX'] || with_config('CXX')
RbConfig::MAKEFILE_CONFIG['CXX'] = cxx if cxx

%w{g O3 Wall}.each do |flag|
  flag = "-#{flag}"
  $CPPFLAGS += " #{flag}" unless $CPPFLAGS.split.include? flag
end

# Add SDK path for C++ standard library headers on macOS
if RUBY_PLATFORM =~ /darwin/
  sdk_path = `xcrun --show-sdk-path 2>/dev/null`.chomp
  if !sdk_path.empty? && File.directory?(sdk_path)
    cxx_include = "#{sdk_path}/usr/include/c++/v1"
    if File.directory?(cxx_include)
      $CPPFLAGS += " -isystem #{cxx_include}"
    end
  end
end

create_makefile('cityhash/cityhash')
