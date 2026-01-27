From: "Vaider7" <Vaider7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Tue, 27 Jan 2026 08:59:17 +0000
Message-ID: <478659.c3803962330@nixpkgs.nixlore.dev>
In-Reply-To: <478659@nixpkgs.nixlore.dev>
References: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659#issuecomment-3803962330
X-GitHub-Login: Vaider7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest nixpkgs error has been narrowed down to
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/n8v9hfr0v5if3k14il4myrcypkac4312-compiler-rt-src-21.1.8
source root is compiler-rt-src-21.1.8/compiler-rt
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/qvyl9jgm1a1mlix44qbsgrd1ipwciamk-X86-support-extension.patch
patching file lib/builtins/CMakeLists.txt
Hunk #1 succeeded at 387 (offset 39 lines).
Hunk #2 succeeded at 901 with fuzz 2 (offset 174 lines).
applying patch /nix/store/iy4wp1wspv98nl2hlqn2w7y5pghfl9jh-normalize-var.patch
patching file cmake/Modules/CompilerRTUtils.cmake
Hunk #1 succeeded at 337 (offset 9 lines).
applying patch /nix/store/8mvcwn96881p7v9zgjgl6n37128ppfig-armv6-no-ldrexd-strexd.patch
patching file lib/builtins/arm/sync_fetch_and_add_8.S
patching file lib/builtins/arm/sync_fetch_and_and_8.S
patching file lib/builtins/arm/sync_fetch_and_max_8.S
patching file lib/builtins/arm/sync_fetch_and_min_8.S
patching file lib/builtins/arm/sync_fetch_and_nand_8.S
patching file lib/builtins/arm/sync_fetch_and_or_8.S
patching file lib/builtins/arm/sync_fetch_and_sub_8.S
patching file lib/builtins/arm/sync_fetch_and_umax_8.S
patching file lib/builtins/arm/sync_fetch_and_umin_8.S
patching file lib/builtins/arm/sync_fetch_and_xor_8.S
applying patch /nix/store/j9lspxnlbkrcskxpxg7q6nb74wnn6v2b-darwin-plistbuddy-workaround.patch
patching file cmake/builtin-config-ix.cmake
Hunk #1 succeeded at 147 with fuzz 1 (offset 50 lines).
applying patch /nix/store/msf66qwbdwxl660wpd823crbf2jgf6m8-armv6-scudo-libatomic.patch
patching file lib/scudo/standalone/CMakeLists.txt
patching file lib/scudo/standalone/tests/CMakeLists.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR>
-- The C compiler identification is Clang 21.1.8 with GNU-like command-line
-- The CXX compiler identification is Clang 21.1.8 with GNU-like command-line
-- The ASM compiler identification is Clang with GNU-like command-line
-- Found assembler: /nix/store/lpxyjpv9rfbwmx2mw1kaaijsi2ldmsji-x86_64-pc-windows-msvc-clang-wrapper-21.1.8/bin/x86_64-pc-windows-msvc-clang
CMake Error at /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/Platform/Windows-Clang.cmake:146 (enable_language):
  No CMAKE_RC_COMPILER could be found.

  Tell CMake where to find the compiler by setting either the environment
  variable "RC" or the CMake cache entry CMAKE_RC_COMPILER to the full path
  to the compiler, or to the compiler name if it is in the PATH.
Call Stack (most recent call first):
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/Platform/Windows-Clang.cmake:262 (__windows_compiler_clang_gnu)
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/Platform/Windows-Clang.cmake:282 (__windows_compiler_clang_base)
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/Platform/Windows-Clang-C.cmake:2 (__windows_compiler_clang)
  /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeCInformation.cmake:48 (include)
  CMakeLists.txt:22 (project)
```
