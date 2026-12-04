From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 15:33:37 +0000
Message-ID: <591713.c7416047944@nixpkgs.nixlore.dev>
In-Reply-To: <591713@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#issuecomment-7416047944
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully used four nixpkgs plugins on darwin: `obs-source-switcher`, `obs-mute-filter`, `obs-vintage-filter`, `obs-shaderfilter`

But I noticed `wrapOBS` crashes on darwin when the scene has a browser source. Plain `obs-studio` doesn't. To reproduce I tried `obs-source-switcher` enabled locally (platforms enabled, plus `-DCMAKE_FRAMEWORK_PATH=${obs-studio}/Frameworks`).

CEF looks for `OBS Helper.app` by the name of the running program, and the wrapper renames the program to `.OBS-wrapped`.

I fixed it with the diff below, give it a try and adjust, since you are more familiar with the package:
```diff
--- a/pkgs/applications/video/obs-studio/wrapper.nix
+++ b/pkgs/applications/video/obs-studio/wrapper.nix
       for entry in $original/Contents/*; do
-        if [ ''${entry##*/} != MacOS ]; then ln -s $entry $app/Contents/; fi
+        case ''${entry##*/} in
+          MacOS | Info.plist) ;;
+          *) ln -s $entry $app/Contents/ ;;
+        esac
       done
@@
-      mv $app/Contents/MacOS/OBS $app/Contents/MacOS/.OBS-wrapped
-      makeBinaryWrapper $app/Contents/MacOS/.OBS-wrapped $app/Contents/MacOS/OBS \
+      # CEF looks for its helpers (OBS Helper.app) by the name of the running
+      # executable, so that one stays OBS, and the bundle starts the wrapper.
+      sed '/CFBundleExecutable/{n;s/OBS/obs-wrapper/;}' $original/Contents/Info.plist \
+        > $app/Contents/Info.plist
+      makeBinaryWrapper $app/Contents/MacOS/OBS $app/Contents/MacOS/obs-wrapper \
@@
-      ln -s ../Applications/OBS.app/Contents/MacOS/OBS $out/bin/obs
+      ln -s ../Applications/OBS.app/Contents/MacOS/obs-wrapper $out/bin/obs
```
macOS then shows "obs-wrapper" in its privacy settings, so a nicer name is welcome.

And the diff for the plugins, if you want to go deeper into it. A separate PR should be fine too. This is not optimal because the CMAKE_FRAMEWORK_PATH lines repeat in every plugin. obs-studio could set that path itself, but I didn't try that yet:

Optional: enable four plugins on darwin
```diff
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
--- a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
@@ -20,11 +20,20 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${obs-studio}/Frameworks")
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/lib/obs-plugins
+    mv $out/*.plugin $out/lib/obs-plugins/
+  '';
+
   meta = {
     description = "OBS Studio plugin to mute audio of a source";
     homepage = "https://github.com/norihiro/obs-mute-filter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
@@ -24,16 +24,24 @@ stdenv.mkDerivation rec {
     qt6.qtbase
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=deprecated-declarations"
+    (if stdenv.cc.isClang then "-Wno-error=unused-function" else "-Wno-error=discarded-qualifiers")
+  ];
 
   cmakeFlags = [
     "-DBUILD_OUT_OF_TREE=On"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${obs-studio}/Frameworks")
   ];
 
   dontWrapQtApps = true;
 
   postInstall = ''
-    rm -rf $out/obs-plugins
+    rm -rf $out/obs-plugins $out/*.plugin
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     mv $out/data $out/share/obs
   '';
 
@@ -42,6 +50,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/exeldro/obs-shaderfilter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
@@ -21,10 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ obs-studio ];
 
-  cmakeFlags = [ "-DBUILD_OUT_OF_TREE=On" ];
+  cmakeFlags = [
+    "-DBUILD_OUT_OF_TREE=On"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${obs-studio}/Frameworks")
+  ];
 
   postInstall = ''
-    rm -rf $out/obs-plugins $out/data
+    rm -rf $out/obs-plugins $out/data $out/*.plugin
   '';
 
   meta = {
@@ -32,6 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/exeldro/obs-source-switcher";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
--- a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
@@ -20,18 +20,31 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${obs-studio}/Frameworks")
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unused-command-line-argument";
+
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/lib/obs-plugins
+        mv $out/*.plugin $out/lib/obs-plugins/
+      ''
+    else
+      ''
+        mkdir $out/lib $out/share
+        mv $out/obs-plugins/64bit $out/lib/obs-plugins
+        rm -rf $out/obs-plugins
+        mv $out/data $out/share/obs
+      '';
 
   meta = {
     description = "OBS Studio filter where the source can be set to be black & white or sepia";
     homepage = "https://github.com/cg2121/obs-vintage-filter";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 }
```
obs-shaderfilter works with OpenGL, the default, but not with Metal.
