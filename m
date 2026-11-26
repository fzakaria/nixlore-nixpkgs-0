From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/93] obs-studio: 32.2.2 -> 33.0.3
Date: Thu, 26 Nov 2026 10:36:49 +0000
Message-ID: <593545.patch.707c56abde7b@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/707c56abde7ba389b5449dc809f6c9c6b276b18d
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../applications/video/obs-studio/default.nix | 47 ++++++++-----------
 .../obs-studio/fix-nix-plugin-path.patch      | 13 -----
 .../applications/video/obs-studio/wrapper.nix | 24 ++++++++--
 3 files changed, 41 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 69b4bb465a1f..ebc3a20b3b8d 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -72,8 +72,8 @@ let
   cef = cef-binary.overrideAttrs (
     oldAttrs:
     let
-      version = "6533";
-      revision = "6";
+      version = "7871";
+      revision = "2";
     in
     {
       inherit version;
@@ -86,8 +86,8 @@ let
           }
         }_v${revision}.tar.xz";
         hash = selectSystem {
-          aarch64-linux = "sha256-ZCUURp6qKaXIh4kQhNLnP33C10Bfffp3JrLbwkswmZk=";
-          x86_64-linux = "sha256-eWMzVRmhnM3FIz9zNMWrAjAm4vPpoMxBcAfAnYZggUY=";
+          aarch64-linux = "sha256-pvBOpaGgVV1oPy2vpmPgcEoOqVTXA97kyrX/Z7oHStA=";
+          x86_64-linux = "sha256-P1x0+MTEsk276f9M/3unZKpNCnISe5aXY0LkNg5DXbM=";
         };
       };
     }
@@ -95,22 +95,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-studio";
-  version = "32.2.2";
+  version = "33.0.3";
 
   src = fetchFromGitHub {
     owner = "obsproject";
     repo = "obs-studio";
     tag = finalAttrs.version;
-    hash = "sha256-JAV3UvM89asUj6P5pD9a+6/Qfa2kFIVQqVfMOZn5MJE=";
+    hash = "sha256-171bpL3Mn/3RFqu1ATE+3u8xoVHqhCPQYM9HdqWv5OY=";
     fetchSubmodules = true;
   };
 
   separateDebugInfo = true;
 
-  patches = [
-    ./fix-nix-plugin-path.patch
-  ];
-
   nativeBuildInputs = [
     addDriverRunpath
     cmake
@@ -169,11 +165,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ simde ];
 
-  # Copied from the obs-linuxbrowser
-  postUnpack = lib.optionalString browserSupport ''
-    ln -s ${cef} cef
-  '';
-
   postPatch = ''
     cp ${./CMakeUserPresets.json} ./CMakeUserPresets.json
   '';
@@ -181,10 +172,12 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "--preset"
     "nixpkgs-${if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}"
-    "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"
+    (lib.cmakeFeature "OBS_VERSION_OVERRIDE" finalAttrs.version)
+    # Module search paths are built from it relative to the executable
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     "-Wno-dev" # kill dev warnings that are useless for packaging
-    "-DENABLE_JACK=ON"
-    "-DENABLE_WEBRTC=ON"
+    (lib.cmakeBool "ENABLE_JACK" true)
+    (lib.cmakeBool "ENABLE_WEBRTC" true)
     (lib.cmakeBool "ENABLE_QSV11" stdenv.hostPlatform.isx86_64)
     (lib.cmakeBool "ENABLE_LIBFDK" withFdk)
     (lib.cmakeBool "ENABLE_SCRIPTING" scriptingSupport)
@@ -194,7 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_AJA" false) # TODO: fix linking against libajantv2
     (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
   ]
-  ++ lib.optional browserSupport "-DCEF_ROOT_DIR=../../cef";
+  ++ lib.optional browserSupport (lib.cmakeFeature "CEF_ROOT_DIR" "${cef}");
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=deprecated-declarations"
@@ -220,23 +213,23 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString browserSupport ''
       # Remove cef components before patchelf, otherwise it will fail
-      rm $out/lib/obs-plugins/libcef.so
-      rm $out/lib/obs-plugins/libEGL.so
-      rm $out/lib/obs-plugins/libGLESv2.so
-      rm $out/lib/obs-plugins/libvk_swiftshader.so
-      rm $out/lib/obs-plugins/libvulkan.so.1
-      rm $out/lib/obs-plugins/chrome-sandbox
+      rm $out/lib/obs-modules/core/libcef.so
+      rm $out/lib/obs-modules/core/libEGL.so
+      rm $out/lib/obs-modules/core/libGLESv2.so
+      rm $out/lib/obs-modules/core/libvk_swiftshader.so
+      rm $out/lib/obs-modules/core/libvulkan.so.1
+      rm $out/lib/obs-modules/core/chrome-sandbox
     '';
 
   postFixup = lib.concatStrings [
     (lib.optionalString stdenv.hostPlatform.isLinux ''
       addDriverRunpath $out/lib/lib*.so
-      addDriverRunpath $out/lib/obs-plugins/*.so
+      addDriverRunpath $out/lib/obs-modules/core/*.so
     '')
 
     (lib.optionalString browserSupport ''
       # Link cef components again after patchelfing other libs
-      ln -sf ${cef}/${cef.buildType}/* $out/lib/obs-plugins/
+      ln -sf ${cef}/${cef.buildType}/* $out/lib/obs-modules/core/
     '')
   ];
 
diff --git a/pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch b/pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch
deleted file mode 100644
index 68d030fe5108..000000000000
--- a/pkgs/applications/video/obs-studio/fix-nix-plugin-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libobs/obs-nix.c b/libobs/obs-nix.c
-index 77c36be5e..fe8a04813 100644
---- a/libobs/obs-nix.c
-+++ b/libobs/obs-nix.c
-@@ -51,7 +51,7 @@ const char *get_module_extension(void)
- 
- static const char *module_bin[] = {
- 	"../../obs-plugins/64bit",
--	OBS_INSTALL_PREFIX "/" OBS_PLUGIN_DESTINATION,
-+	OBS_PLUGIN_DESTINATION,
- 	FLATPAK_PLUGIN_PATH "/" OBS_PLUGIN_DESTINATION,
- };
- 
diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
index a5c8082501d0..a60e955ad6bb 100644
--- a/pkgs/applications/video/obs-studio/wrapper.nix
+++ b/pkgs/applications/video/obs-studio/wrapper.nix
@@ -28,16 +28,34 @@ symlinkJoin {
       wrapCommandLine = [
         "wrapProgram"
         "$out/bin/obs"
-        ''--set OBS_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
-        ''--set OBS_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''
+        # Plugins in the new layout, see below
+        ''--set OBS_PLUGINS_PATH "$out/lib/obs-studio-plugins"''
+        # Plugins in the legacy layout (lib/obs-plugins/<plugin>.so)
+        ''--set OBS_LEGACY_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
+        ''--set OBS_LEGACY_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''
       ]
       ++ lib.lists.unique pluginArguments;
     in
+    # Plugins in the new layout install lib/obs-modules/plugins/<plugin>.so
+    # and share/obs/obs-modules/plugins/<plugin>, but OBS_PLUGINS_PATH
+    # expects <plugin>/<plugin>.so and <plugin>/data
     ''
+      mkdir -p $out/lib/obs-studio-plugins
+      for module in ${pluginsJoined}/lib/obs-modules/plugins/*.so; do
+        [ -e "$module" ] || continue
+        name=$(basename "$module" .so)
+        mkdir "$out/lib/obs-studio-plugins/$name"
+        ln -s "$module" "$out/lib/obs-studio-plugins/$name/$name.so"
+        data="${pluginsJoined}/share/obs/obs-modules/plugins/$name"
+        if [ -d "$data" ]; then
+          ln -s "$data" "$out/lib/obs-studio-plugins/$name/data"
+        fi
+      done
+
       ${lib.concatStringsSep " " wrapCommandLine}
 
       # Remove unused obs-plugins dir to not cause confusion
-      rm -r $out/share/obs/obs-plugins
+      rm -rf $out/share/obs/obs-plugins
       # Leave some breadcrumbs
       echo 'Plugins are at ${pluginsJoined}/share/obs/obs-plugins' > $out/share/obs/obs-plugins-README
     '';
