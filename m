From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] wrappers: preserve invocation policy and native argument ownership
Date: Fri, 24 Jul 2026 02:02:46 +0000
Message-ID: <545092.patch.999208616af4@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/999208616af42b6ce91d8ef9307c07af02699689
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select role-indexed caller inputs without mutating them, and carry selected policy separately from rendering history across delegation. Bind native header and importer providers, interpret primary option policy with capable compilers, and preserve linker operands and caller-owned arguments.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../add-darwin-ldflags-before.sh              |  15 +-
 .../bintools-wrapper/add-env-hooks.sh         |  21 +
 .../bintools-wrapper/add-flags.sh             |  15 +-
 .../bintools-wrapper/add-hardening.sh         |   2 +-
 .../bintools-wrapper/default.nix              |  33 +-
 .../bintools-wrapper/ld-wrapper.sh            |  98 +-
 .../bintools-wrapper/setup-hook.sh            |  27 +-
 .../cc-wrapper/add-clang-cc-cflags-before.sh  |   3 +
 .../build-support/cc-wrapper/add-env-hooks.sh |  28 +
 pkgs/build-support/cc-wrapper/add-flags.sh    |  58 +-
 .../cc-wrapper/add-gnat-extra-flags.sh        |  17 +-
 .../build-support/cc-wrapper/add-hardening.sh |   2 +-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh   | 196 ++--
 pkgs/build-support/cc-wrapper/default.nix     | 309 +++++-
 pkgs/build-support/cc-wrapper/gnat-wrapper.sh |  92 +-
 .../build-support/cc-wrapper/primary-query.sh |  87 ++
 pkgs/build-support/cc-wrapper/setup-hook.sh   |  94 +-
 .../cc-wrapper/use-gcc-for-libs.nix           |  16 +
 .../pkg-config-wrapper/add-flags.sh           |  14 +-
 .../pkg-config-wrapper/default.nix            |   5 +-
 .../pkg-config-wrapper/pkg-config-wrapper.sh  |  15 +-
 pkgs/build-support/rust/hooks/default.nix     |   4 +
 .../rust/hooks/rust-bindgen-hook.sh           |   8 +-
 pkgs/build-support/wrapper-common/README.md   | 460 +++++++++
 .../wrapper-common/darwin-sdk-setup.bash      |  18 +-
 pkgs/build-support/wrapper-common/utils.bash  | 253 ++++-
 pkgs/by-name/cc/ccls/package.nix              |   8 +
 pkgs/by-name/cc/ccls/wrapper                  |   4 +-
 pkgs/by-name/cl/clang-uml/package.nix         |   6 +
 pkgs/by-name/cl/clang-uml/wrapper             |  19 +-
 pkgs/by-name/cl/clazy/package.nix             |  32 +-
 pkgs/by-name/ed/edgetx/package.nix            |  14 +-
 pkgs/by-name/fe/fex/package.nix               |  12 +-
 .../in/include-what-you-use/package.nix       |   2 +
 pkgs/by-name/in/include-what-you-use/wrapper  |  19 +-
 pkgs/by-name/po/ponyc/nix-codegen.patch       |  40 +-
 .../androidndk-pkgs/androidndk-pkgs.nix       |   3 +-
 .../llvm/common/clang-tools/default.nix       |  10 +-
 .../compilers/llvm/common/clang-tools/wrapper |   6 +-
 .../swift/by-name/sw/swift-driver/package.nix |   2 +
 ...reserve-Cxx-interop-driver-selection.patch |  52 +
 .../swift/by-name/sw/swift/driver-jobs.nix    |  90 ++
 .../swift/by-name/sw/swift/package.nix        |  19 +-
 .../swift/by-name/sw/swiftc/package.nix       |   3 +-
 ...dlib-flags-from-the-wrapped-compiler.patch | 128 ++-
 .../tools/misc/binutils/default.nix           |   1 +
 .../tools/rust/bindgen/default.nix            |  16 +-
 .../development/tools/rust/rustup/default.nix |   2 +
 pkgs/test/cc-wrapper/atomics.cc               |  11 +-
 pkgs/test/cc-wrapper/default.nix              |  54 +-
 pkgs/test/cc-wrapper/gcc-for-libs.nix         |  31 +
 pkgs/test/cc-wrapper/gnat.nix                 |  52 +
 pkgs/test/cc-wrapper/hardening.nix            |   7 +-
 pkgs/test/cc-wrapper/linker-policy.nix        | 243 +++++
 pkgs/test/cc-wrapper/native-policy.nix        | 180 ++++
 pkgs/test/cc-wrapper/native-query-effects.nix | 106 ++
 pkgs/test/cc-wrapper/operation-policy.h       |  18 +
 pkgs/test/cc-wrapper/operations.nix           | 950 ++++++++++++++++++
 pkgs/test/cc-wrapper/role-projection.nix      |  99 ++
 pkgs/test/cc-wrapper/setup-hooks.nix          | 130 +++
 pkgs/test/default.nix                         |   5 +
 61 files changed, 3694 insertions(+), 570 deletions(-)
 create mode 100644 pkgs/build-support/bintools-wrapper/add-env-hooks.sh
 create mode 100644 pkgs/build-support/cc-wrapper/add-env-hooks.sh
 create mode 100644 pkgs/build-support/cc-wrapper/primary-query.sh
 create mode 100644 pkgs/build-support/cc-wrapper/use-gcc-for-libs.nix
 create mode 100644 pkgs/build-support/wrapper-common/README.md
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0005-Preserve-Cxx-interop-driver-selection.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift/driver-jobs.nix
 create mode 100644 pkgs/test/cc-wrapper/gcc-for-libs.nix
 create mode 100644 pkgs/test/cc-wrapper/gnat.nix
 create mode 100644 pkgs/test/cc-wrapper/linker-policy.nix
 create mode 100644 pkgs/test/cc-wrapper/native-policy.nix
 create mode 100644 pkgs/test/cc-wrapper/native-query-effects.nix
 create mode 100644 pkgs/test/cc-wrapper/operation-policy.h
 create mode 100644 pkgs/test/cc-wrapper/operations.nix
 create mode 100644 pkgs/test/cc-wrapper/role-projection.nix
 create mode 100644 pkgs/test/cc-wrapper/setup-hooks.nix

[nixlore: this patch is 270741 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh b/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
diff --git a/pkgs/build-support/bintools-wrapper/add-env-hooks.sh b/pkgs/build-support/bintools-wrapper/add-env-hooks.sh
diff --git a/pkgs/build-support/bintools-wrapper/add-flags.sh b/pkgs/build-support/bintools-wrapper/add-flags.sh
diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
diff --git a/pkgs/build-support/cc-wrapper/add-env-hooks.sh b/pkgs/build-support/cc-wrapper/add-env-hooks.sh
diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
diff --git a/pkgs/build-support/cc-wrapper/add-gnat-extra-flags.sh b/pkgs/build-support/cc-wrapper/add-gnat-extra-flags.sh
diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
diff --git a/pkgs/build-support/cc-wrapper/primary-query.sh b/pkgs/build-support/cc-wrapper/primary-query.sh
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
diff --git a/pkgs/build-support/cc-wrapper/use-gcc-for-libs.nix b/pkgs/build-support/cc-wrapper/use-gcc-for-libs.nix
diff --git a/pkgs/build-support/pkg-config-wrapper/add-flags.sh b/pkgs/build-support/pkg-config-wrapper/add-flags.sh
diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
diff --git a/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh b/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
diff --git a/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh b/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
diff --git a/pkgs/build-support/wrapper-common/README.md b/pkgs/build-support/wrapper-common/README.md
diff --git a/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash b/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash
diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
diff --git a/pkgs/by-name/cc/ccls/package.nix b/pkgs/by-name/cc/ccls/package.nix
diff --git a/pkgs/by-name/cc/ccls/wrapper b/pkgs/by-name/cc/ccls/wrapper
diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
diff --git a/pkgs/by-name/cl/clang-uml/wrapper b/pkgs/by-name/cl/clang-uml/wrapper
diff --git a/pkgs/by-name/cl/clazy/package.nix b/pkgs/by-name/cl/clazy/package.nix
diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
diff --git a/pkgs/by-name/in/include-what-you-use/package.nix b/pkgs/by-name/in/include-what-you-use/package.nix
diff --git a/pkgs/by-name/in/include-what-you-use/wrapper b/pkgs/by-name/in/include-what-you-use/wrapper
diff --git a/pkgs/by-name/po/ponyc/nix-codegen.patch b/pkgs/by-name/po/ponyc/nix-codegen.patch
diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0005-Preserve-Cxx-interop-driver-selection.patch b/pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0005-Preserve-Cxx-interop-driver-selection.patch
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/driver-jobs.nix b/pkgs/development/compilers/swift/by-name/sw/swift/driver-jobs.nix
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
diff --git a/pkgs/test/cc-wrapper/atomics.cc b/pkgs/test/cc-wrapper/atomics.cc
diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
diff --git a/pkgs/test/cc-wrapper/gcc-for-libs.nix b/pkgs/test/cc-wrapper/gcc-for-libs.nix
diff --git a/pkgs/test/cc-wrapper/gnat.nix b/pkgs/test/cc-wrapper/gnat.nix
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
diff --git a/pkgs/test/cc-wrapper/linker-policy.nix b/pkgs/test/cc-wrapper/linker-policy.nix
diff --git a/pkgs/test/cc-wrapper/native-policy.nix b/pkgs/test/cc-wrapper/native-policy.nix
diff --git a/pkgs/test/cc-wrapper/native-query-effects.nix b/pkgs/test/cc-wrapper/native-query-effects.nix
diff --git a/pkgs/test/cc-wrapper/operation-policy.h b/pkgs/test/cc-wrapper/operation-policy.h
diff --git a/pkgs/test/cc-wrapper/operations.nix b/pkgs/test/cc-wrapper/operations.nix
diff --git a/pkgs/test/cc-wrapper/role-projection.nix b/pkgs/test/cc-wrapper/role-projection.nix
diff --git a/pkgs/test/cc-wrapper/setup-hooks.nix b/pkgs/test/cc-wrapper/setup-hooks.nix
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/999208616af42b6ce91d8ef9307c07af02699689.patch
