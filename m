From: "S0PEX" <S0PEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libdbm-251.25410.129 fails to build, blocking Goland 2025.2.2 and IDEA Ultimate 2025.2.2 installation
Date: Thu, 09 Oct 2025 10:15:18 +0000
Message-ID: <450236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450236
X-GitHub-Login: S0PEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Attempting to install `goland-2025.2.2` or `idea-ultimate-2025.2.2` on NixOS fails because the dependency `libdbm-251.25410.129` cannot be built. The failure occurs during the `configurePhase` with a CMake compatibility error:
```shell
ibdbm> source root is source/native/LinuxGlobalMenu
libdbm> Running phase: patchPhase
libdbm> applying patch /nix/store/h276l6ljnavww5mlvfnaxmlh75xyvhz1-libdbm-headers.patch
libdbm> patching file CMakeLists.txt
libdbm> Running phase: updateAutotoolsGnuConfigScriptsPhase
libdbm> Running phase: configurePhase
libdbm> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/doc/dbm -DCMAKE_INSTALL_INFODIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129
libdbm> CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
libdbm>   Compatibility with CMake < 3.5 has been removed from CMake.
libdbm>
libdbm>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
libdbm>   to tell CMake that the project requires at least <min> but has been updated
libdbm>   to work with policies introduced by <max> or earlier.
libdbm>
libdbm>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
libdbm>
libdbm>
libdbm> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv' failed with exit code 1;
       last 20 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/8750h4x3ngrmq3bw95b5rm4f28cqbyx6-source
       > source root is source/native/LinuxGlobalMenu
       > Running phase: patchPhase
       > applying patch /nix/store/h276l6ljnavww5mlvfnaxmlh75xyvhz1-libdbm-headers.patch
       > patching file CMakeLists.txt
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/doc/dbm -DCMAKE_INSTALL_INFODIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
> Building NixOS configuration
warning: Git tree '/home/s0pex/nixos-config' is dirty
these 22 derivations will be built:
  /nix/store/s2i4kj1y0s826nwbcynwpbdslr1b56jp-jcef-jetbrains-1014.drv
  /nix/store/bj9fgwwd7zxfb96sb28nn4n5axn6l4c0-jetbrains-jdk-jcef-21.0.7-b1038.58.drv
  /nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv
  /nix/store/6dpfggjq43lmzpf7v7jswygrvx1bdmmc-datagrip-2025.2.3.drv
  /nix/store/bmjcjv0d3wb65pszbk3vy59br3n2xs2y-goland-2025.2.2.drv
  /nix/store/chqcdmqpasgjnalqw77j6c9w2qgvv3dg-idea-ultimate-2025.2.2.drv
  /nix/store/7yk14ag30z1yyn8hg458laxn8xd0vzg4-home-manager-path.drv
  /nix/store/acqi2cs6avxs9b8a6k6czyqig43isfs3-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/8fdzfcgiwj1wymz3dm69nj5j98c6727n-goland-2025.2.2-fish-completions.drv
  /nix/store/dnh0gvy8350ccq1bzj2cg1crb304h68j-idea-ultimate-2025.2.2-fish-completions.drv
  /nix/store/k0x19wj59w55rcpyyjrb43fq9m81vmvd-datagrip-2025.2.3-fish-completions.drv
  /nix/store/bsdzcvnyz9hbskqh7g8k7yl9by3ga5ah-s0pex-fish-completions.drv
  /nix/store/j89rma3c48mh568pjnyw330w26c6zm5p-man-paths.drv
  /nix/store/9sk2pd0yl1yfgna7mlk92fib8birww9a-man-cache.drv
  /nix/store/jqimqjb6kyzwakq12kfsi33z2c175mrw-hm_.manpath.drv
  /nix/store/29pyi2mlsxwrgbd62ibmvdy7h2nd5422-home-manager-files.drv
  /nix/store/sc898d7mz40nk14n17lcb0l7fgdjapis-user-environment.drv
  /nix/store/mqgj63n1a1lqnv0di0n1f09d5dm8l3dr-home-manager-generation.drv
  /nix/store/bxh755xi6mvadpkf6j9mmahak113xj19-unit-home-manager-s0pex.service.drv
  /nix/store/snpsa2dm7sxllqr5hq0780s1dzhhdyxa-system-units.drv
  /nix/store/7rmcnzjliyymbv8f8nw2jpaxbbw788j3-etc.drv
  /nix/store/fq4164f4s6axjdsxyc7jv7185zym5c4r-nixos-system-um790-25.11.20251007.c9b6fb7.drv
libdbm> building '/nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv'
jcef-jetbrains> building '/nix/store/s2i4kj1y0s826nwbcynwpbdslr1b56jp-jcef-jetbrains-1014.drv'
libdbm> Running phase: unpackPhase
libdbm> unpacking source archive /nix/store/8750h4x3ngrmq3bw95b5rm4f28cqbyx6-source
jcef-jetbrains> Running phase: unpackPhase
jcef-jetbrains> unpacking source archive /nix/store/imxzxd88z77si0sm74niw0qsqwlwb31d-source
jcef-jetbrains> source root is source
jcef-jetbrains> Running phase: patchPhase
jcef-jetbrains> Running phase: updateAutotoolsGnuConfigScriptsPhase
jcef-jetbrains> Running phase: configurePhase
jcef-jetbrains> patching script interpreter paths in .
jcef-jetbrains> ./jb/tools/linux/build_java.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./jb/tools/linux/teamcity_build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./jb/tools/linux/build_native.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./jb/tools/linux/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./jb/tools/linux/create_bundle.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./jb/tools/mac/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/make_readme.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/make_jar.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/make_all_jni_headers.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/distrib/linux32/compile.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/distrib/linux32/run.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/distrib/linux64/compile.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/distrib/linux64/run.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/distrib/macosx64/compile.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/run_tests.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/make_docs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/make_jni_header.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/make_distrib.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/compile.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/run.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
jcef-jetbrains> ./tools/fix_style.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
jcef-jetbrains> -- The C compiler identification is GNU 14.3.0
jcef-jetbrains> -- The CXX compiler identification is GNU 14.3.0
jcef-jetbrains> -- Detecting C compiler ABI info
jcef-jetbrains> -- Detecting C compiler ABI info - done
jcef-jetbrains> -- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
jcef-jetbrains> -- Detecting C compile features
jcef-jetbrains> -- Detecting C compile features - done
jcef-jetbrains> -- Detecting CXX compiler ABI info
jcef-jetbrains> -- Detecting CXX compiler ABI info - done
jcef-jetbrains> -- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
jcef-jetbrains> -- Detecting CXX compile features
jcef-jetbrains> -- Detecting CXX compile features - done
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_UNDEFINED_VAR_TEMPLATE
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_UNDEFINED_VAR_TEMPLATE - Success
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_UNUSED_LOCAL_TYPEDEFS
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_UNUSED_LOCAL_TYPEDEFS - Success
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_LITERAL_SUFFIX
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_LITERAL_SUFFIX - Success
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_NARROWING
jcef-jetbrains> -- Performing Test COMPILER_SUPPORTS_NO_NARROWING - Success
jcef-jetbrains> CMake Warning (dev) at CMakeLists.txt:217 (find_package):
jcef-jetbrains>   Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
jcef-jetbrains>   are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
jcef-jetbrains>   the cmake_policy command to set the policy and suppress this warning.
jcef-jetbrains>
jcef-jetbrains> This warning is for project developers.  Use -Wno-dev to suppress it.
jcef-jetbrains>
jcef-jetbrains> -- Found PythonInterp: /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python (found version "3.13.7")
jcef-jetbrains> -- Using Python: /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python
jcef-jetbrains> -- Found JNI: /nix/store/0x556ql275jkl46k6lklpyvwn5c4p244-openjdk-21.0.8+9/include (Required is at least version "1.7") found components: AWT JVM
jcef-jetbrains> -- Generating native/jcef_version.h file...
jcef-jetbrains> File native/jcef_version.h updated.
jcef-jetbrains> CMake Warning (dev) at remote/CMakeLists.txt:7 (find_package):
jcef-jetbrains>   Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
jcef-jetbrains>   --help-policy CMP0167" for policy details.  Use the cmake_policy command to
jcef-jetbrains>   set the policy and suppress this warning.
jcef-jetbrains>
jcef-jetbrains> This warning is for project developers.  Use -Wno-dev to suppress it.
jcef-jetbrains>
jcef-jetbrains> -- Found Boost: /nix/store/pfljy718vzlbycg1l9rzzh8rpzcjg9il-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found version "1.87.0") found components: filesystem
jcef-jetbrains> -- Found thrift: /nix/store/sabdzcsyvaqin7zd9wxa2hpkyd98lqlv-thrift-0.22.0
jcef-jetbrains> -- Found ZLIB: /nix/store/6qi8skh85ci2k9gvl27nnh3kiy32qnsz-zlib-1.3.1/lib/libz.so (found version "1.3.1")
jcef-jetbrains> -- Found OpenSSL: /nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2/lib/libcrypto.so (found version "3.5.2")
jcef-jetbrains> -- Found libevent: /nix/store/axnrw331y5h7x4jjbdg3622iigikifc7-libevent-2.1.12/lib/libevent.so
jcef-jetbrains> -- Compile cef_server.thrift to C++...
jcef-jetbrains> -- Compile cef_server.thrift to Java...
jcef-jetbrains> -- Compile cef_client.thrift to C++...
jcef-jetbrains> -- Compile cef_client.thrift to Java...
jcef-jetbrains> -- Compile shared.thrift to C++...
jcef-jetbrains> -- Compile shared.thrift to Java...
jcef-jetbrains> -- Patching java interfaces at /build/source/java/com/jetbrains/cef/remote/thrift_codegen...
jcef-jetbrains> Running /build/source/jb/tools/common/patch_thrift_interfaces.py /build/source/java/com/jetbrains/cef/remote/thrift_codegen/
jcef-jetbrains> -- *** CEF CONFIGURATION SETTINGS ***
jcef-jetbrains> -- Generator:                    Ninja
jcef-jetbrains> -- Platform:                     Linux
jcef-jetbrains> -- Project architecture:         x86_64
jcef-jetbrains> -- Build type:                   Release
jcef-jetbrains> -- Binary distribution root:     /build/source/third_party/cef/cef_binary_122.1.9+gd14e051+chromium-122.0.6261.94_linux64_minimal
jcef-jetbrains> -- CEF sandbox:                  ON
jcef-jetbrains> -- Standard libraries:           X11
jcef-jetbrains> -- Compile defines:              __STDC_CONSTANT_MACROS;__STDC_FORMAT_MACROS;_FILE_OFFSET_BITS=64;CEF_USE_SANDBOX
jcef-jetbrains> -- Compile defines (Debug):
jcef-jetbrains> -- Compile defines (Release):    NDEBUG
jcef-jetbrains> -- C compile flags:              -fno-strict-aliasing;-fPIC;-fstack-protector;-funwind-tables;-fvisibility=hidden;--param=ssp-buffer-size=4;-pipe;-pthread;-Wall;-Werror;-Wno-missing-field-initializers;-Wno-unused-parameter;-Wno-error=comment;-Wno-comment;-Wno-deprecated-declarations;-m64;-march=x86-64 -std=c99;-Wno-unused-local-typedefs
jcef-jetbrains> -- C compile flags (Debug):      -O2;-g
jcef-jetbrains> -- C compile flags (Release):    -O2;-fdata-sections;-ffunction-sections;-fno-ident;-U_FORTIFY_SOURCE;-D_FORTIFY_SOURCE=2
jcef-jetbrains> -- C++ compile flags:            -fno-strict-aliasing;-fPIC;-fstack-protector;-funwind-tables;-fvisibility=hidden;--param=ssp-buffer-size=4;-pipe;-pthread;-Wall;-Werror;-Wno-missing-field-initializers;-Wno-unused-parameter;-Wno-error=comment;-Wno-comment;-Wno-deprecated-declarations;-m64;-march=x86-64 -fno-exceptions;-fno-rtti;-fno-threadsafe-statics;-fvisibility-inlines-hidden;-std=c++17;-Wsign-compare;-Wno-undefined-var-template;-Wno-literal-suffix;-Wno-narrowing;-Wno-attributes
jcef-jetbrains> -- C++ compile flags (Debug):    -O2;-g
jcef-jetbrains> -- C++ compile flags (Release):  -O2;-fdata-sections;-ffunction-sections;-fno-ident;-U_FORTIFY_SOURCE;-D_FORTIFY_SOURCE=2
jcef-jetbrains> -- Exe link flags:               -fPIC;-pthread;-Wl,--disable-new-dtags;-Wl,--fatal-warnings;-Wl,-rpath,.;-Wl,-z,noexecstack;-Wl,-z,now;-Wl,-z,relro;-m64
jcef-jetbrains> -- Exe link flags (Debug):
jcef-jetbrains> -- Exe link flags (Release):     -Wl,-O1;-Wl,--as-needed;-Wl,--gc-sections
jcef-jetbrains> -- Shared link flags:            -fPIC;-pthread;-Wl,--disable-new-dtags;-Wl,--fatal-warnings;-Wl,-rpath,.;-Wl,-z,noexecstack;-Wl,-z,now;-Wl,-z,relro;-m64
jcef-jetbrains> -- Shared link flags (Debug):
jcef-jetbrains> -- Shared link flags (Release):  -Wl,-O1;-Wl,--as-needed;-Wl,--gc-sections
jcef-jetbrains> -- CEF Binary files:             chrome-sandbox;libcef.so;libEGL.so;libGLESv2.so;libvk_swiftshader.so;libvulkan.so.1;snapshot_blob.bin;v8_context_snapshot.bin;vk_swiftshader_icd.json
jcef-jetbrains> -- CEF Resource files:           chrome_100_percent.pak;chrome_200_percent.pak;resources.pak;icudtl.dat;locales
jcef-jetbrains> -- *** JCEF CONFIGURATION SETTINGS ***
jcef-jetbrains> -- Python executable:            /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python
jcef-jetbrains> -- Java directory:               /nix/store/0x556ql275jkl46k6lklpyvwn5c4p244-openjdk-21.0.8+9
jcef-jetbrains> -- JNI libraries:                /nix/store/0x556ql275jkl46k6lklpyvwn5c4p244-openjdk-21.0.8+9/lib/openjdk/lib/libjawt.so;/nix/store/0x556ql275jkl46k6lklpyvwn5c4p244-openjdk-21.0.8+9/lib/openjdk/lib/server/libjvm.so
jcef-jetbrains> -- JNI include directories:      /nix/store/0x556ql275jkl46k6lklpyvwn5c4p244-openjdk-21.0.8+9/include;/nix/store/0x556ql275jkl46k6lklpyvwn5c4p244-openjdk-21.0.8+9/include
jcef-jetbrains> -- Configuring done (1.1s)
jcef-jetbrains> -- Generating done (0.0s)
jcef-jetbrains> -- Build files have been written to: /build/source/jcef_build
jcef-jetbrains> Running phase: buildPhase
jcef-jetbrains> build flags: -j16
jcef-jetbrains> [1/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_lock.cc.o
jcef-jetbrains> [2/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_lock_impl.cc.o
jcef-jetbrains> [3/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_thread_checker_impl.cc.o
jcef-jetbrains> [4/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/shutdown_checker.cc.o
jcef-jetbrains> [5/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_atomic_flag.cc.o
jcef-jetbrains> [6/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_ref_counted.cc.o
jcef-jetbrains> [7/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_callback_internal.cc.o
jcef-jetbrains> [8/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_weak_ptr.cc.o
jcef-jetbrains> [9/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/base_ref_counted_cpptoc.cc.o
jcef-jetbrains> [10/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_callback_helpers.cc.o
jcef-jetbrains> [11/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/accessibility_handler_cpptoc.cc.o
jcef-jetbrains> [12/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_logging.cc.o
jcef-jetbrains> [13/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/base_scoped_cpptoc.cc.o
jcef-jetbrains> [14/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/audio_handler_cpptoc.cc.o
jcef-jetbrains> [15/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/transfer_util.cc.o
jcef-jetbrains> [16/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/app_cpptoc.cc.o
jcef-jetbrains> [17/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/cookie_visitor_cpptoc.cc.o
jcef-jetbrains> [18/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/completion_callback_cpptoc.cc.o
jcef-jetbrains> [19/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/command_handler_cpptoc.cc.o
jcef-jetbrains> [20/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/browser_process_handler_cpptoc.cc.o
jcef-jetbrains> [21/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/delete_cookies_callback_cpptoc.cc.o
jcef-jetbrains> [22/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/context_menu_handler_cpptoc.cc.o
jcef-jetbrains> [23/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/cookie_access_filter_cpptoc.cc.o
jcef-jetbrains> [24/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/dialog_handler_cpptoc.cc.o
jcef-jetbrains> [25/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/dev_tools_message_observer_cpptoc.cc.o
jcef-jetbrains> [26/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/client_cpptoc.cc.o
jcef-jetbrains> [27/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/end_tracing_callback_cpptoc.cc.o
jcef-jetbrains> [28/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/domvisitor_cpptoc.cc.o
jcef-jetbrains> [29/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/download_image_callback_cpptoc.cc.o
jcef-jetbrains> [30/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/download_handler_cpptoc.cc.o
jcef-jetbrains> [31/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/display_handler_cpptoc.cc.o
jcef-jetbrains> [32/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/drag_handler_cpptoc.cc.o
jcef-jetbrains> [33/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/find_handler_cpptoc.cc.o
jcef-jetbrains> [34/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/focus_handler_cpptoc.cc.o
jcef-jetbrains> [35/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/frame_handler_cpptoc.cc.o
jcef-jetbrains> [36/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/jsdialog_handler_cpptoc.cc.o
jcef-jetbrains> [37/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/extension_handler_cpptoc.cc.o
jcef-jetbrains> [38/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/keyboard_handler_cpptoc.cc.o
jcef-jetbrains> [39/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/media_sink_device_info_callback_cpptoc.cc.o
jcef-jetbrains> [40/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/media_observer_cpptoc.cc.o
jcef-jetbrains> [41/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/life_span_handler_cpptoc.cc.o
jcef-jetbrains> [42/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/menu_model_delegate_cpptoc.cc.o
jcef-jetbrains> [43/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/pdf_print_callback_cpptoc.cc.o
jcef-jetbrains> [44/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/media_route_create_callback_cpptoc.cc.o
jcef-jetbrains> [45/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/permission_handler_cpptoc.cc.o
jcef-jetbrains> [46/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/navigation_entry_visitor_cpptoc.cc.o
jcef-jetbrains> [47/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/print_handler_cpptoc.cc.o
jcef-jetbrains> [48/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/load_handler_cpptoc.cc.o
jcef-jetbrains> [49/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/read_handler_cpptoc.cc.o
jcef-jetbrains> [50/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/resource_bundle_handler_cpptoc.cc.o
jcef-jetbrains> [51/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/render_process_handler_cpptoc.cc.o
jcef-jetbrains> [52/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/response_filter_cpptoc.cc.o
jcef-jetbrains> [53/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/resolve_callback_cpptoc.cc.o
jcef-jetbrains> [54/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/request_context_handler_cpptoc.cc.o
jcef-jetbrains> [55/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/resource_handler_cpptoc.cc.o
jcef-jetbrains> [56/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/render_handler_cpptoc.cc.o
jcef-jetbrains> [57/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/run_file_dialog_callback_cpptoc.cc.o
jcef-jetbrains> [58/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/set_cookie_callback_cpptoc.cc.o
jcef-jetbrains> [59/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/task_cpptoc.cc.o
jcef-jetbrains> [60/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/resource_request_handler_cpptoc.cc.o
jcef-jetbrains> [61/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/string_visitor_cpptoc.cc.o
jcef-jetbrains> [62/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/request_handler_cpptoc.cc.o
jcef-jetbrains> [63/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/scheme_handler_factory_cpptoc.cc.o
jcef-jetbrains> [64/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/server_handler_cpptoc.cc.o
jcef-jetbrains> [65/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/urlrequest_client_cpptoc.cc.o
jcef-jetbrains> [66/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/v8accessor_cpptoc.cc.o
jcef-jetbrains> [67/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/test/translator_test_ref_ptr_client_cpptoc.cc.o
jcef-jetbrains> [68/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/write_handler_cpptoc.cc.o
jcef-jetbrains> [69/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/test/translator_test_scoped_client_child_cpptoc.cc.o
jcef-jetbrains> [70/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/v8array_buffer_release_callback_cpptoc.cc.o
jcef-jetbrains> [71/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/test/test_server_handler_cpptoc.cc.o
jcef-jetbrains> [72/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/test/translator_test_ref_ptr_client_child_cpptoc.cc.o
jcef-jetbrains> [73/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/test/translator_test_scoped_client_cpptoc.cc.o
jcef-jetbrains> [74/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/v8interceptor_cpptoc.cc.o
jcef-jetbrains> [75/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/v8handler_cpptoc.cc.o
jcef-jetbrains> [76/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/button_delegate_cpptoc.cc.o
jcef-jetbrains> [77/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/panel_delegate_cpptoc.cc.o
jcef-jetbrains> [78/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/browser_view_delegate_cpptoc.cc.o
jcef-jetbrains> [79/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/menu_button_delegate_cpptoc.cc.o
jcef-jetbrains> [80/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/textfield_delegate_cpptoc.cc.o
jcef-jetbrains> [81/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/view_delegate_cpptoc.cc.o
jcef-jetbrains> [82/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/auth_callback_ctocpp.cc.o
jcef-jetbrains> [83/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/binary_value_ctocpp.cc.o
jcef-jetbrains> [84/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/before_download_callback_ctocpp.cc.o
jcef-jetbrains> [85/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/callback_ctocpp.cc.o
jcef-jetbrains> [86/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/browser_ctocpp.cc.o
jcef-jetbrains> [87/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/cookie_manager_ctocpp.cc.o
jcef-jetbrains> [88/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/context_menu_params_ctocpp.cc.o
jcef-jetbrains> [89/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/window_delegate_cpptoc.cc.o
jcef-jetbrains> [90/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/command_line_ctocpp.cc.o
jcef-jetbrains> [91/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/domdocument_ctocpp.cc.o
jcef-jetbrains> [92/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/browser_host_ctocpp.cc.o
jcef-jetbrains> [93/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/download_item_callback_ctocpp.cc.o
jcef-jetbrains> [94/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/dictionary_value_ctocpp.cc.o
jcef-jetbrains> [95/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/domnode_ctocpp.cc.o
jcef-jetbrains> [96/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/download_item_ctocpp.cc.o
jcef-jetbrains> [97/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/file_dialog_callback_ctocpp.cc.o
jcef-jetbrains> [98/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/drag_data_ctocpp.cc.o
jcef-jetbrains> [99/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/extension_ctocpp.cc.o
jcef-jetbrains> [100/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/jsdialog_callback_ctocpp.cc.o
jcef-jetbrains> [101/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/media_access_callback_ctocpp.cc.o
jcef-jetbrains> [102/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/frame_ctocpp.cc.o
jcef-jetbrains> [103/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/get_extension_resource_callback_ctocpp.cc.o
jcef-jetbrains> [104/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/list_value_ctocpp.cc.o
jcef-jetbrains> [105/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/image_ctocpp.cc.o
jcef-jetbrains> [106/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/media_route_ctocpp.cc.o
jcef-jetbrains> [107/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/media_source_ctocpp.cc.o
jcef-jetbrains> [108/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/media_sink_ctocpp.cc.o
jcef-jetbrains> [109/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/media_router_ctocpp.cc.o
jcef-jetbrains> [110/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/navigation_entry_ctocpp.cc.o
jcef-jetbrains> [111/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/menu_model_ctocpp.cc.o
jcef-jetbrains> [112/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/preference_registrar_ctocpp.cc.o
jcef-jetbrains> [113/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/post_data_ctocpp.cc.o
jcef-jetbrains> [114/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/permission_prompt_callback_ctocpp.cc.o
jcef-jetbrains> [115/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/registration_ctocpp.cc.o
jcef-jetbrains> [116/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/post_data_element_ctocpp.cc.o
jcef-jetbrains> [117/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/print_dialog_callback_ctocpp.cc.o
jcef-jetbrains> [118/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/print_job_callback_ctocpp.cc.o
jcef-jetbrains> [119/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/process_message_ctocpp.cc.o
jcef-jetbrains> [120/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/print_settings_ctocpp.cc.o
jcef-jetbrains> [121/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/preference_manager_ctocpp.cc.o
jcef-jetbrains> [122/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/resource_bundle_ctocpp.cc.o
jcef-jetbrains> [123/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/resource_read_callback_ctocpp.cc.o
jcef-jetbrains> [124/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/resource_skip_callback_ctocpp.cc.o
jcef-jetbrains> [125/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/request_ctocpp.cc.o
jcef-jetbrains> [126/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/request_context_ctocpp.cc.o
jcef-jetbrains> [127/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/run_context_menu_callback_ctocpp.cc.o
jcef-jetbrains> [128/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/run_quick_menu_callback_ctocpp.cc.o
jcef-jetbrains> [129/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/shared_process_message_builder_ctocpp.cc.o
jcef-jetbrains> [130/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/select_client_certificate_callback_ctocpp.cc.o
jcef-jetbrains> [131/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/server_ctocpp.cc.o
jcef-jetbrains> [132/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/stream_reader_ctocpp.cc.o
jcef-jetbrains> [133/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/scheme_registrar_ctocpp.cc.o
jcef-jetbrains> [134/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/stream_writer_ctocpp.cc.o
jcef-jetbrains> [135/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/response_ctocpp.cc.o
jcef-jetbrains> [136/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/sslinfo_ctocpp.cc.o
jcef-jetbrains> [137/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/shared_memory_region_ctocpp.cc.o
jcef-jetbrains> [138/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/sslstatus_ctocpp.cc.o
jcef-jetbrains> [139/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/thread_ctocpp.cc.o
jcef-jetbrains> [140/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/task_runner_ctocpp.cc.o
jcef-jetbrains> [141/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/urlrequest_ctocpp.cc.o
jcef-jetbrains> [142/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/v8stack_frame_ctocpp.cc.o
jcef-jetbrains> [143/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/v8exception_ctocpp.cc.o
jcef-jetbrains> [144/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/v8stack_trace_ctocpp.cc.o
jcef-jetbrains> [145/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/waitable_event_ctocpp.cc.o
jcef-jetbrains> [146/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/v8context_ctocpp.cc.o
jcef-jetbrains> [147/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/value_ctocpp.cc.o
jcef-jetbrains> [148/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/x509cert_principal_ctocpp.cc.o
jcef-jetbrains> [149/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/test_server_ctocpp.cc.o
jcef-jetbrains> [150/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/xml_reader_ctocpp.cc.o
jcef-jetbrains> [151/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/zip_reader_ctocpp.cc.o
jcef-jetbrains> [152/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/test_server_connection_ctocpp.cc.o
jcef-jetbrains> [153/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/x509certificate_ctocpp.cc.o
jcef-jetbrains> [154/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/translator_test_ref_ptr_library_child_child_ctocpp.cc.o
jcef-jetbrains> [155/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/v8value_ctocpp.cc.o
jcef-jetbrains> [156/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/translator_test_scoped_library_child_child_ctocpp.cc.o
jcef-jetbrains> [157/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/translator_test_ref_ptr_library_child_ctocpp.cc.o
jcef-jetbrains> [158/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/translator_test_ref_ptr_library_ctocpp.cc.o
jcef-jetbrains> [159/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/fill_layout_ctocpp.cc.o
jcef-jetbrains> [160/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/translator_test_scoped_library_ctocpp.cc.o
jcef-jetbrains> [161/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/translator_test_scoped_library_child_ctocpp.cc.o
jcef-jetbrains> [162/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/box_layout_ctocpp.cc.o
jcef-jetbrains> [163/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/layout_ctocpp.cc.o
jcef-jetbrains> [164/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/display_ctocpp.cc.o
jcef-jetbrains> [165/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/menu_button_pressed_lock_ctocpp.cc.o
jcef-jetbrains> [166/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/overlay_controller_ctocpp.cc.o
jcef-jetbrains> [167/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/browser_view_ctocpp.cc.o
jcef-jetbrains> [168/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/button_ctocpp.cc.o
jcef-jetbrains> [169/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/label_button_ctocpp.cc.o
jcef-jetbrains> [170/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/test/translator_test_ctocpp.cc.o
jcef-jetbrains> [171/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/cef_byte_read_handler.cc.o
jcef-jetbrains> [172/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/libcef_dll_wrapper2.cc.o
jcef-jetbrains> [173/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/cef_closure_task.cc.o
jcef-jetbrains> [174/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/scroll_view_ctocpp.cc.o
jcef-jetbrains> [175/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/menu_button_ctocpp.cc.o
jcef-jetbrains> [176/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/textfield_ctocpp.cc.o
jcef-jetbrains> [177/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/cef_scoped_temp_dir.cc.o
jcef-jetbrains> [178/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/panel_ctocpp.cc.o
jcef-jetbrains> [179/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/view_ctocpp.cc.o
jcef-jetbrains> [180/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/ctocpp/views/window_ctocpp.cc.o
jcef-jetbrains> [181/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/cef_message_router_utils.cc.o
jcef-jetbrains> [182/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/cef_stream_resource_handler.cc.o
jcef-jetbrains> [183/330] Building CXX object native/CMakeFiles/jcef_helper.dir/util_posix.cpp.o
jcef-jetbrains> [184/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/libcef_dll_wrapper.cc.o
jcef-jetbrains> [185/330] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/wrapper/cef_zip_archive.cc.o
libdbm> source root is source/native/LinuxGlobalMenu
libdbm> Running phase: patchPhase
libdbm> applying patch /nix/store/h276l6ljnavww5mlvfnaxmlh75xyvhz1-libdbm-headers.patch
libdbm> patching file CMakeLists.txt
libdbm> Running phase: updateAutotoolsGnuConfigScriptsPhase
libdbm> Running phase: configurePhase
libdbm> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/doc/dbm -DCMAKE_INSTALL_INFODIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129
libdbm> CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
libdbm>   Compatibility with CMake < 3.5 has been removed from CMake.
libdbm>
libdbm>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
libdbm>   to tell CMake that the project requires at least <min> but has been updated
libdbm>   to work with policies introduced by <max> or earlier.
libdbm>
libdbm>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
libdbm>
libdbm>
libdbm> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv' failed with exit code 1;
       last 20 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/8750h4x3ngrmq3bw95b5rm4f28cqbyx6-source
       > source root is source/native/LinuxGlobalMenu
       > Running phase: patchPhase
       > applying patch /nix/store/h276l6ljnavww5mlvfnaxmlh75xyvhz1-libdbm-headers.patch
       > patching file CMakeLists.txt
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/doc/dbm -DCMAKE_INSTALL_INFODIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/p724dq0lm7ka5s64mqxgq1b1lk3vy1qj-libdbm-251.25410.129
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv
error: 1 dependencies of derivation '/nix/store/6dpfggjq43lmzpf7v7jswygrvx1bdmmc-datagrip-2025.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bmjcjv0d3wb65pszbk3vy59br3n2xs2y-goland-2025.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/chqcdmqpasgjnalqw77j6c9w2qgvv3dg-idea-ultimate-2025.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k0x19wj59w55rcpyyjrb43fq9m81vmvd-datagrip-2025.2.3-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7yk14ag30z1yyn8hg458laxn8xd0vzg4-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j89rma3c48mh568pjnyw330w26c6zm5p-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mqgj63n1a1lqnv0di0n1f09d5dm8l3dr-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sc898d7mz40nk14n17lcb0l7fgdjapis-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7rmcnzjliyymbv8f8nw2jpaxbbw788j3-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fq4164f4s6axjdsxyc7jv7185zym5c4r-nixos-system-um790-25.11.20251007.c9b6fb7.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv' failed with exit code 1;
┃        last 20 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/8750h4x3ngrmq3bw95b5rm4f28cqbyx6-source
┃        > source root is source/native/LinuxGlobalMenu
┃        > Running phase: patchPhase
┃        > applying patch /nix/store/h276l6ljnavww5mlvfnaxmlh75xyvhz1-libdbm-headers.patch
┃        > patching file CMakeLists.txt
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p724dq0lm7ka5s64mqxgq…
┃        > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
┃        >   Compatibility with CMake < 3.5 has been removed from CMake.
┃        >
┃        >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
┃        >   to tell CMake that the project requires at least <min> but has been updated
┃        >   to work with policies introduced by <max> or earlier.
┃        >
┃        >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
┃        >
┃        >
┃        > -- Configuring incomplete, errors occurred!
┃        For full logs, run:
┃          nix log /nix/store/llabjjq45j599rzc232isc2divsdgzkg-libdbm-251.25410.129.drv
```
### Additional context

flake.lock:
```json
 "nixpkgs": {
      "locked": {
        "lastModified": 1759831965,
        "narHash": "sha256-vgPm2xjOmKdZ0xKA6yLXPJpjOtQPHfaZDRtH+47XEBo=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "c9b6fb798541223bbb396d287d16f43520250518",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    }
```
### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450236
