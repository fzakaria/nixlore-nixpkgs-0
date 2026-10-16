From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rssguard: add darwin support
Date: Fri, 16 Oct 2026 02:52:08 +0000
Message-ID: <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
In-Reply-To: <574680@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680/commits/755df5e211701c2ec4bc28a6f58da45d508e136a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like upstream, use the QtMultimedia media player on darwin, so mpv is
only needed on linux.

On darwin, upstream installs everything into Contents/MacOS relative to
the prefix, so install into an app bundle and only wrap the executable,
as wrapQtAppsHook would also wrap the dylibs next to it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/rs/rssguard/package.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 2b0c2c071be9..6658ddb4e0c4 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     icu
-    mpv-unwrapped
     qt6.qt5compat
     qt6.qtbase
     qt6.qtimageformats
@@ -53,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qttools
     qt6.qtwebengine
     zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    mpv-unwrapped
   ];
 
   cmakeFlags = [
@@ -60,19 +62,37 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_ICU" true)
     (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
+    (lib.cmakeBool "ENABLE_MEDIAPLAYER_QTMULTIMEDIA" stdenv.hostPlatform.isDarwin)
     (lib.cmakeBool "ENABLE_TESTING" true)
+  ]
+  ++
     # Plugins are looked up in <bindir>/../${CMAKE_INSTALL_LIBDIR}/rssguard, so it must be relative
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    lib.optionals stdenv.hostPlatform.isLinux [
+      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    ]
+  # On macOS, everything is installed into Contents/MacOS relative to the prefix
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/rssguard.app")
+    (lib.cmakeFeature "CMAKE_INSTALL_NAME_DIR" "${placeholder "out"}/Applications/rssguard.app/Contents/MacOS")
   ];
 
   env.GOFLAGS = "-mod=vendor -trimpath";
 
   dontWrapGApps = true;
 
+  # The hook would also wrap the dylibs installed next to the executable in the bundle
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapQtApp $out/Applications/rssguard.app/Contents/MacOS/rssguard
+    mkdir -p $out/bin
+    ln -s $out/Applications/rssguard.app/Contents/MacOS/{rssguard,rssguard-article-extractor} $out/bin/
+  '';
+
   doCheck = true;
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -107,6 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
       tebriel
     ];
     mainProgram = "rssguard";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
