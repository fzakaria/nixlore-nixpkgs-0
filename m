From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rssguard: modernize
Date: Fri, 16 Oct 2026 02:52:07 +0000
Message-ID: <574680.patch.12b7304f564d@nixpkgs.nixlore.dev>
In-Reply-To: <574680@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680/commits/12b7304f564d7739afc11970d5e86694c88a287f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugins are looked up relative to the binary using CMAKE_INSTALL_LIBDIR,
which nixpkgs sets to an absolute path. Pass a relative one instead of
quoting the build type, which only worked around it by disabling NDEBUG
and building without optimizations (#563621).

Match upstream's release build: disable IS_DEVBUILD, enable ICU and
gzip-compressed sitemaps, add qtimageformats, and run the unit tests.

Also enable structuredAttrs and strictDeps, and add versionCheckHook and
an updateScript.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/rs/rssguard/package.nix | 78 ++++++++++++++++++----------
 1 file changed, 52 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 53ce934e1e65..2b0c2c071be9 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -2,24 +2,31 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
   buildGoModule,
+  cmake,
   go,
-  qt6,
+  icu,
   mpv-unwrapped,
+  nix-update-script,
+  qt6,
+  versionCheckHook,
   wrapGAppsHook4,
   writableTmpDirAsHomeHook,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rssguard";
   version = "5.2.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "martinrotter";
     repo = "rssguard";
     tag = finalAttrs.version;
-    sha256 = "sha256-Q1TRIBvFWrc2+TdlmsRCWkMM916VGbkXIWnQ6QREn/o=";
+    hash = "sha256-Q1TRIBvFWrc2+TdlmsRCWkMM916VGbkXIWnQ6QREn/o=";
     fetchSubmodules = true;
   };
 
@@ -28,27 +35,35 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ${finalAttrs.passthru.goModules} resources/scripts/standalone/article-extractor/vendor
   '';
 
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtmultimedia
-    qt6.qtwebengine
-    qt6.qttools
-    qt6.qt5compat
-    mpv-unwrapped
-  ];
   nativeBuildInputs = [
     cmake
     go
-    wrapGAppsHook4
     qt6.wrapQtAppsHook
+    wrapGAppsHook4
     writableTmpDirAsHomeHook
   ];
 
-  # This string must have quotes around Release or the package will break!
-  # See https://github.com/NixOS/nixpkgs/issues/563621
-  cmakeBuildType = "\"Release\"";
+  buildInputs = [
+    icu
+    mpv-unwrapped
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtimageformats
+    qt6.qtmultimedia
+    qt6.qttools
+    qt6.qtwebengine
+    zlib
+  ];
 
-  cmakeFlags = [ (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux) ];
+  cmakeFlags = [
+    (lib.cmakeBool "IS_DEVBUILD" false)
+    (lib.cmakeBool "ENABLE_ICU" true)
+    (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
+    (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
+    (lib.cmakeBool "ENABLE_TESTING" true)
+    # Plugins are looked up in <bindir>/../${CMAKE_INSTALL_LIBDIR}/rssguard, so it must be relative
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
 
   env.GOFLAGS = "-mod=vendor -trimpath";
 
@@ -58,29 +73,40 @@ stdenv.mkDerivation (finalAttrs: {
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  passthru.goModules =
-    (buildGoModule {
-      pname = "rssguard-article-extractor";
-      inherit (finalAttrs) version src;
-      modRoot = "resources/scripts/standalone/article-extractor";
-      vendorHash = "sha256-SUwNdHh9XAgX/2Jm0LK8kNjNZNu/1kRuk7/ew2WI3rg=";
-    }).goModules;
+  doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = "HOME QT_QPA_PLATFORM";
+  preVersionCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  passthru = {
+    goModules =
+      (buildGoModule {
+        pname = "rssguard-article-extractor";
+        inherit (finalAttrs) version src;
+        modRoot = "resources/scripts/standalone/article-extractor";
+        vendorHash = "sha256-SUwNdHh9XAgX/2Jm0LK8kNjNZNu/1kRuk7/ew2WI3rg=";
+      }).goModules;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Simple RSS/Atom feed reader with online synchronization";
-    mainProgram = "rssguard";
     longDescription = ''
       RSS Guard is a simple, light and easy-to-use RSS/ATOM feed aggregator
       developed using Qt framework and with online feed synchronization support
       for ownCloud/Nextcloud.
     '';
     homepage = "https://github.com/martinrotter/rssguard";
-    changelog = "https://github.com/martinrotter/rssguard/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/martinrotter/rssguard/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       jluttine
       tebriel
     ];
+    mainProgram = "rssguard";
+    platforms = lib.platforms.linux;
   };
 })
