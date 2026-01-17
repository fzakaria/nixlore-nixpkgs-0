From: "lonnetkirisame" <szfsy06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] kdePackages: add Darwin platform support
Date: Sat, 17 Jan 2026 13:10:59 +0000
Message-ID: <481022.patch.8010cc50b53c@nixpkgs.nixlore.dev>
In-Reply-To: <481022@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022/commits/8010cc50b53c1632817ec19a87b268e3f6ba0db9
X-GitHub-Login: KirisameLonnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add darwinExcludedDeps list to mk-kde-derivation.nix for filtering
  Linux-only dependencies on macOS (wayland, polkit, pulseaudio-qt, etc.)
- Filter qtwayland and kdoctools from extra build inputs on Darwin
- Disable X11 in kglobalaccel on Darwin
- Add Darwin-specific dependency exclusions in kio, kwallet, karchive,
  and kfilemetadata
---
 pkgs/kde/frameworks/karchive/default.nix      |  3 +-
 pkgs/kde/frameworks/kfilemetadata/default.nix |  5 +-
 pkgs/kde/frameworks/kglobalaccel/default.nix  | 11 ++++
 pkgs/kde/frameworks/kio/default.nix           |  3 +
 pkgs/kde/frameworks/kwallet/default.nix       |  7 +++
 pkgs/kde/lib/mk-kde-derivation.nix            | 56 +++++++++++++++++--
 6 files changed, 78 insertions(+), 7 deletions(-)

diff --git a/pkgs/kde/frameworks/karchive/default.nix b/pkgs/kde/frameworks/karchive/default.nix
index d9d15c9592a8..22221f105768 100644
--- a/pkgs/kde/frameworks/karchive/default.nix
+++ b/pkgs/kde/frameworks/karchive/default.nix
@@ -3,6 +3,7 @@
   qttools,
   pkg-config,
   xz,
+  bzip2,
 }:
 mkKdeDerivation {
   pname = "karchive";
@@ -11,5 +12,5 @@ mkKdeDerivation {
     qttools
     pkg-config
   ];
-  extraBuildInputs = [ xz ];
+  extraBuildInputs = [ xz bzip2 ];
 }
diff --git a/pkgs/kde/frameworks/kfilemetadata/default.nix b/pkgs/kde/frameworks/kfilemetadata/default.nix
index 9bd377380c18..c4a0f92c9a75 100644
--- a/pkgs/kde/frameworks/kfilemetadata/default.nix
+++ b/pkgs/kde/frameworks/kfilemetadata/default.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   mkKdeDerivation,
   pkg-config,
   attr,
@@ -18,12 +20,13 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
-    attr
     ebook_tools
     exiv2
     ffmpeg
     kconfig
     kdegraphics-mobipocket
     libappimage
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    attr
   ];
 }
diff --git a/pkgs/kde/frameworks/kglobalaccel/default.nix b/pkgs/kde/frameworks/kglobalaccel/default.nix
index 10d40753ae30..802f431ebbdf 100644
--- a/pkgs/kde/frameworks/kglobalaccel/default.nix
+++ b/pkgs/kde/frameworks/kglobalaccel/default.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   mkKdeDerivation,
   qttools,
 }:
@@ -6,4 +8,13 @@ mkKdeDerivation {
   pname = "kglobalaccel";
 
   extraNativeBuildInputs = [ qttools ];
+
+  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DKF_IGNORE_PLATFORM_CHECK=ON"
+    "-DWITH_X11=OFF"
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    KF_IGNORE_PLATFORM_CHECK = "1";
+  };
 }
diff --git a/pkgs/kde/frameworks/kio/default.nix b/pkgs/kde/frameworks/kio/default.nix
index f2ee6fb684e3..5245f58f5767 100644
--- a/pkgs/kde/frameworks/kio/default.nix
+++ b/pkgs/kde/frameworks/kio/default.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   mkKdeDerivation,
   qt5compat,
   qttools,
@@ -18,6 +20,7 @@ mkKdeDerivation {
     qt5compat
     qttools
     kauth
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     acl
     attr
   ];
diff --git a/pkgs/kde/frameworks/kwallet/default.nix b/pkgs/kde/frameworks/kwallet/default.nix
index 6f78a1b9d4fe..6f48d7a30470 100644
--- a/pkgs/kde/frameworks/kwallet/default.nix
+++ b/pkgs/kde/frameworks/kwallet/default.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   mkKdeDerivation,
   pkg-config,
   gpgme,
@@ -17,6 +19,11 @@ mkKdeDerivation {
     gpgme
     libgcrypt
     libsecret
+  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     kdoctools
   ];
+
+  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DBUILD_KWALLET_QUERY=OFF"
+  ];
 }
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 54f7f922d94e..0f05b6b4b2de 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -92,7 +92,53 @@ in
 }@args:
 let
   depNames = dependencies.${pname} or [ ];
-  filteredDepNames = builtins.filter (dep: !(builtins.elem dep excludeDependencies)) depNames;
+  darwinExcludedDeps = lib.optionals stdenv.hostPlatform.isDarwin [
+    "acl"
+    "attr"
+    "kdoctools"
+    "libfakekey"
+    "modemmanager-qt"
+    "polkit"
+    "polkit-qt-1"
+    "plasma-wayland-protocols"
+    "pulseaudio-qt"
+    "qtwayland"
+    "wayland"
+    "wayland-protocols"
+  ];
+
+  filteredDepNames = builtins.filter (
+    dep:
+    !(builtins.elem dep excludeDependencies)
+    && !(builtins.elem dep darwinExcludedDeps)
+  ) depNames;
+
+  filteredExtraBuildInputs =
+    if stdenv.hostPlatform.isDarwin then
+      lib.filter (
+        drv:
+        let name = lib.getName drv; in
+        name != "qtwayland" && name != "kdoctools"
+      ) extraBuildInputs
+    else
+      extraBuildInputs;
+
+  filteredExtraPropagatedBuildInputs =
+    if stdenv.hostPlatform.isDarwin then
+      lib.filter (
+        drv:
+        let name = lib.getName drv; in
+        name != "qtwayland" && name != "kdoctools"
+      ) extraPropagatedBuildInputs
+    else
+      extraPropagatedBuildInputs;
+
+  filteredExtraCmakeFlags =
+    if stdenv.hostPlatform.isDarwin then
+      lib.filter (flag: !(lib.hasInfix "QtWaylandScanner_EXECUTABLE" flag)) extraCmakeFlags
+      ++ [ "-DBUILD_DOCS=OFF" ]
+    else
+      extraCmakeFlags;
 
   # FIXME(later): this is wrong for cross, some of these things really need to go into nativeBuildInputs,
   # but cross is currently very broken anyway, so we can figure this out later.
@@ -147,13 +193,13 @@ let
     ++ lib.optionals hasPythonBindings [
       python3Packages.pyside6
     ]
-    ++ extraBuildInputs;
+    ++ filteredExtraBuildInputs;
 
     # FIXME: figure out what to propagate here
-    propagatedBuildInputs = deps ++ extraPropagatedBuildInputs;
+    propagatedBuildInputs = deps ++ filteredExtraPropagatedBuildInputs;
     strictDeps = true;
 
-    cmakeFlags = [ "-DQT_MAJOR_VERSION=6" ] ++ extraCmakeFlags;
+    cmakeFlags = [ "-DQT_MAJOR_VERSION=6" ] ++ filteredExtraCmakeFlags;
 
     separateDebugInfo = true;
 
@@ -176,7 +222,7 @@ let
     license = lib.filter (l: l != null) (map (l: licensesBySpdxId.${l}) licenseInfo.${pname});
     teams = [ lib.teams.qt-kde ];
     # Platforms are currently limited to what upstream tests in CI, but can be extended if there's interest.
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.darwin;
   }
   // (args.meta or { });
 
