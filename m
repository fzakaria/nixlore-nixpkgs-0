From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: with `structuredAttrs` some `fixupPhase` hooks don't run on outputs created by other hooks in `fixupPhase`
Date: Mon, 02 Nov 2026 20:44:24 +0000
Message-ID: <582405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582405
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be race condition since so far I've only seen this for -debug and it is created in fixupPhase by audit-tmpdir.sh
Perhaps the $prefix does not exist
https://github.com/NixOS/nixpkgs/blob/99822bd43ecf4e269194c01157ec85ae0bf33d00/pkgs/build-support/setup-hooks/audit-tmpdir.sh#L10

For example, look at this diff of build logs (both logs have been normalized and sorted)
```diff
diff --git a/qtquickeffectmaker-6.12.0.log b/qtquickeffectmaker-6.12.0.log
index 636029d..33636f6 100644
--- a/qtquickeffectmaker-6.12.0.log
+++ b/qtquickeffectmaker-6.12.0.log
@@ -247,7 +247,6 @@ SBOM:
 [N/21] Linking CXX executable bin/qqem
 [N/21] Running rcc for resource qml
 build flags: -jN
-checking for references to /build/ in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-debug...
 checking for references to /build/ in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0...
 cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/share/doc/QQEffectMaker -DCMAKE_INSTALL_INFODIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/lib -DCMAKE_STRIP=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-wrapper-16.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-wrapper-16.2.0/bin/ranlib -DCMAKE_AR=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-wrapper-16.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0 --log-level=STATUS -DCMAKE_SYSTEM_VERSION=
 cmake: enabled parallel building
@@ -256,15 +255,13 @@ install flags: -jN install
 making symlink relative: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-debug/lib/debug/.build-id/XX/BUILD_ID.sourceoverlay
 making symlink relative: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-debug/lib/debug/qqem
 patching script interpreter paths in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0
-patching script interpreter paths in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-debug
 separate-debug-info: copying patched source files to /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-debug/src/overlay...
 separate-debug-info: recording checksum of source files for debug support...
 separating debug info from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/bin/qqem (build ID BUILD_ID)
 setting SOURCE_DATE_EPOCH to timestamp 1790440258 of file "qtquickeffectmaker-everywhere-src-6.12.0/tools/qqem/uniformmodel.h"
 shrinking /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/bin/qqem
 shrinking RPATHs of ELF executables and libraries in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0
-shrinking RPATHs of ELF executables and libraries in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-debug
 source root is qtquickeffectmaker-everywhere-src-6.12.0
-stripping (with command strip and flags -S -p) in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0-debug/lib
 stripping (with command strip and flags -S -p) in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/lib /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-6.12.0/bin
+structuredAttrs is enabled
 unpacking source archive /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtquickeffectmaker-everywhere-src-6.12.0.tar.xz
```
Unsorted screenshot

https://github.com/user-attachments/assets/204e0624-e03b-405d-bcef-4b3e88b72eae

Batch sorted screenshot
https://github.com/user-attachments/assets/a44fea3a-89d7-406a-8e11-7898ef3dbe53

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582405
