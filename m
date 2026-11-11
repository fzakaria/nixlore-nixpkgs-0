From: "cloudaxes" <cloudaxes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eden
Date: Wed, 11 Nov 2026 15:27:08 +0000
Message-ID: <586771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586771
X-GitHub-Login: cloudaxes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Putting this in configuration.nix: 

 programs.eden = {
    enable = true;
  };

Give the error:

Unsupported GCC version 15.3.0.  Only 16 and up are supported.

eden recently started requiring GCC 16 or above.  The following change in configuration.nix fixes the issue

 programs.eden = {
  enable = true;
  package = pkgs.eden.override { stdenv = pkgs.gcc16Stdenv; };
};

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/048fyrz2w37yrj652l89whdq2bxv99bc-eden-0.2.1-unstable-2026-11-10.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10
       Last 25 log lines:
       > Running phase: configurePhase
       > patching file include/vk_mem_alloc.h
       > patching file libusb/os/netbsd_usb.c
       > patching file include/jwt/algorithm.hpp
       > patching file source/effect_lexer.cpp
       > cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/share/doc/yuzu -DCMAKE_INSTALL_INFODIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/include -DCMAKE_INSTALL_SBINDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10/lib -DCMAKE_STRIP=/nix/store/0592hadxldzhhd3ppc6nskslzd39fwlz-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/0592hadxldzhhd3ppc6nskslzd39fwlz-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/0592hadxldzhhd3ppc6nskslzd39fwlz-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/li1pf9hfw7z3vhjxljj6vw29ma79nlgi-eden-0.2.1-unstable-2026-11-10 -DFETCHCONTENT_FULLY_DISCONNECTED=ON -DVulkanHeaders_FORCE_BUNDLED=ON -DYUZU_TESTS=OFF -DYUZU_BUILD_PRESET=generic -DENABLE_QT=ON -DENABLE_QT_TRANSLATION=OFF -DYUZU_USE_QT_MULTIMEDIA=ON -DYUZU_USE_QT_WEB_ENGINE=ON -DYUZU_USE_BUNDLED_SDL3=OFF -DYUZU_USE_BUNDLED_FFMPEG=OFF -DYUZU_USE_EXTERNAL_FFMPEG=OFF -DENABLE_CUBEB=ON -DUSE_DISCORD_PRESENCE=ON -DENABLE_UPDATE_CHECKER=OFF -DENABLE_WEB_SERVICE=ON -DENABLE_WERROR=OFF -DQT_OPTIONAL_TOOLS_PATH=/nix/store/xvags9r6yzvi9sz6vhwvxb0n40dd8rbc-qttools-6.11.2 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/xvags9r6yzvi9sz6vhwvxb0n40dd8rbc-qttools-6.11.2 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/xvags9r6yzvi9sz6vhwvxb0n40dd8rbc-qttools-6.11.2 -DPROTOC_EXE=/nix/store/wipl9w5yl6xw5scnfka6yv8mz6ywxydh-protobuf-34.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/wipl9w5yl6xw5scnfka6yv8mz6ywxydh-protobuf-34.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/wipl9w5yl6xw5scnfka6yv8mz6ywxydh-protobuf-34.1/bin/protoc -DPROTOC_EXE=/nix/store/wipl9w5yl6xw5scnfka6yv8mz6ywxydh-protobuf-34.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/wipl9w5yl6xw5scnfka6yv8mz6ywxydh-protobuf-34.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/wipl9w5yl6xw5scnfka6yv8mz6ywxydh-protobuf-34.1/bin/protoc
       > -- The C compiler identification is GNU 15.3.0
       > -- The CXX compiler identification is GNU 15.3.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/0592hadxldzhhd3ppc6nskslzd39fwlz-gcc-wrapper-15.3.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/0592hadxldzhhd3ppc6nskslzd39fwlz-gcc-wrapper-15.3.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at externals/cmake-modules/CompilerChecks.cmake:25 (message):
       >   Unsupported GCC version 15.3.0.  Only 16 and up are supported.
       > Call Stack (most recent call first):
       >   CMakeLists.txt:14 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/048fyrz2w37yrj652l89whdq2bxv99bc-eden-0.2.1-unstable-2026-11-10.drv
error: Cannot build '/nix/store/8yjj2vv2l42hva3zzkbgrksz31n28c89-hwdb.bin.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/97nq0dz8wvnrb2xdxbhivv7x80i1jfvw-hwdb.bin
error: Cannot build '/nix/store/dh62lb9j5bxcflsnabrc824nsglmgrsa-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pnc69wlxnxg2xc8hh05miaqvcnisv626-system-path
error: Cannot build '/nix/store/ypbd66yi8m82zanh928na4n7zbv9ww8c-udev-rules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bsy0c7amkzvcdvfs859gn3p4hg5wzkds-udev-rules
error: Cannot build '/nix/store/jl5qvrm6byc4z836b0sk4kghvyygr01f-nixos-system-framework13-26.05.20261108.ac588ef.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p2ip805jgplms9y0i5slxf4rcdr6qyq7-nixos-system-framework13-26.05.20261108.ac588ef
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."6e36d711ac034d65a91538d61dba0994".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"         
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.05 (Yarara), 26.05.20261108.ac588ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"home-manger, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/z8ncvs9623khkj8lsz4iznqffy89p6b9-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586771
