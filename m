From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full-8.1.2: failed checking for nvcc
Date: Sun, 09 Aug 2026 15:15:41 +0000
Message-ID: <548167.c5232228581@nixpkgs.nixlore.dev>
In-Reply-To: <548167@nixpkgs.nixlore.dev>
References: <548167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548167#issuecomment-5232228581
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: `nixpkgs` -> `ref` -> `f13ff45afd1bb73e640eaa08a7066dbed07e3238` seems to now be re-broken

```
         nix log /nix/store/6jxkgp8d6bwjizz4zggnr5a4nyllrxgn-frei0r-plugins-3.2.1.drv
error: Cannot build '/nix/store/gfibjh45blb1fn79pxwryg7jh539l6q5-ffmpeg-full-8.1.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7krjpl9mq2lmv5ibmjp1m92ngw80gxsp-ffmpeg-full-8.1.2
         /nix/store/7qwldks0aff1hiyq6l441mcjq554d9vs-ffmpeg-full-8.1.2-lib
         /nix/store/98jjfk32wry1g8i3z9hqjqzl4c8fmjr5-ffmpeg-full-8.1.2-bin
         /nix/store/a8g7wsq0bplwwsbgq8g7q9s6lyl00yjp-ffmpeg-full-8.1.2-data
         /nix/store/kwyg2i643yk2n7z5m1zgpqkzsn9lgsg3-ffmpeg-full-8.1.2-man
         /nix/store/wp2ipa7izsnbmf0k92qlwd91472n9cx7-ffmpeg-full-8.1.2-doc
         /nix/store/ylfmcsyaklsgjikjf2n4azxfwkad5vvm-ffmpeg-full-8.1.2-dev
error: Cannot build '/nix/store/897lp6nxa31j3vzc2fh7c0l0v5swy33w-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wlydkcskxjzbrgq9jzgb6wym6n9w26jl-system-path
error: Cannot build '/nix/store/0bkr733lwkvwlmxr6ybj1jfcf7n5c2vp-nixos-system-ssd-26.11.20260807.f13ff45.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/87fyj3bkdrbpyyvd6hfjmifbvvn0gb1h-nixos-system-ssd-26.11.20260807.f13ff45
```

> `nix log /nix/store/6jxkgp8d6bwjizz4zggnr5a4nyllrxgn-frei0r-plugins-3.2.1.drv`

```
structuredAttrs is enabled
source: sourcing removeStubsFromRunpathHook.bash (hostOffset=0) (targetOffset=1)
source: added removeStubsFromRunpathHookRegistration to prePhases
Sourcing fix-elf-files.sh
Running phase: removeStubsFromRunpathHookRegistration
@nix { "action": "setPhase", "phase": "removeStubsFromRunpathHookRegistration" }
removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qffb4yhvmirdzwp9dlb74zk8mr4xz1cq-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/doc/frei0r -DCMAKE_INSTALL_INFODIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/lib -DCMAKE_STRIP=/nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1
-- The C compiler identification is GNU 15.3.0
-- The CXX compiler identification is GNU 15.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:911 (message):
  Could not find `nvcc` executable in any searched paths, please set
  CUDAToolkit_ROOT
Call Stack (most recent call first):
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:962 (_CUDAToolkit_find_failure_message)
  /nix/store/153zwn96df5g76ahwl2pcn5hsi6xxgmg-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
  /nix/store/153zwn96df5g76ahwl2pcn5hsi6xxgmg-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  CMakeLists.txt:27 (find_package)

-- Configuring incomplete, errors occurred!
```

... I've tried disabling `withCudaNVCC` and `withCudaLLVM`, both one at a time and at the same time, and all results in no-joy 🤷 

So current work-around is back to OP's workaround of pinning via `pkgs-old`

Not sure if I should loop-in any `frei0r-plugins` package maintainers but, for now, will hold-off on adding more notification noise
