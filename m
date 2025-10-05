From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] civetweb: 1.15 -> 1.16, apply patch for CVE-2025-55763
Date: Sun, 05 Oct 2025 14:44:55 +0000
Message-ID: <446986.c3369106190@nixpkgs.nixlore.dev>
In-Reply-To: <446986@nixpkgs.nixlore.dev>
References: <446986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446986#issuecomment-3369106190
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on top of master:
```
% nix-build --no-out-link . -A pkgs.civetweb
this derivation will be built:
  /nix/store/bag3nr8fbgl1ryddk5rs95x2mr9036a1-civetweb-1.16.drv
building '/nix/store/bag3nr8fbgl1ryddk5rs95x2mr9036a1-civetweb-1.16.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/39445dw643ifxsysz0p1690dckaip4i8-source
source root is source
Running phase: patchPhase
applying patch /nix/store/3b7lw3rm649777bk3izm6raqp2awhixi-fix-pkg-config-files.patch
patching file cmake/civetweb-cpp.pc.in
patching file cmake/civetweb.pc.in
applying patch /nix/store/ba8wks11nfsrcn75k1cjr07qp4pg10zj-CVE-2025-55763.patch
patching file src/civetweb.c
Hunk #1 succeeded at 15242 (offset -337 lines).
Hunk #2 succeeded at 15254 (offset -337 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/st
ore/6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjw
nh7ins55l-civetweb-1.16/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16/share/doc/civetweb -DCMAKE_INSTALL_INFODIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16/shar
e/info -DCMAKE_INSTALL_MANDIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/js8ndyjkfzqd6n3rqn5iz3gvhclkskgy-civetweb-1.16-dev/include -DCMAKE_INSTALL_SBI
NDIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/6mj13f8dxrc9mn5hcdi5qjwnh
7ins55l-civetweb-1.16/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0
vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/
6mj13f8dxrc9mn5hcdi5qjwnh7ins55l-civetweb-1.16 -DBUILD_SHARED_LIBS=ON -DCIVETWEB_ENABLE_CXX=ON -DCIVETWEB_ENABLE_IPV6=ON -DCIVETWEB_BUILD_TESTING=OFF -DCIVETWEB_THREAD_STACK_SIZE=0
CMake Error at CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
