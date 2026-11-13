From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openttd{,-jgrpp}: modernize, add Darwin support
Date: Fri, 13 Nov 2026 03:19:46 +0000
Message-ID: <581254.c6842787056@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254#issuecomment-6842787056
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM on Linux, I didn't realize there were already a few open PRs adding darwin support for this until after I had finished my own version. I'll share my diff below since it builds directly on your changes and keeps things minimal, while still including the .app bundle and all features for both packages.

Feel free to use it if you'd like! If you do include it, you might consider adding the authors of those other PRs as commit co-authors too. Our approaches are slightly different, but we are all working toward the same goal here:

darwin diff
```diff
diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -56,11 +56,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xDpDEeWdAWMyA/I+ioQR98vwrL9WXYd5AjswJ4NuVMY=";
   };
 
-  postPatch = lib.optionalString withFluidSynth ''
-    substituteInPlace src/music/fluidsynth.cpp \
-      --replace-fail "/usr/share/soundfonts/default.sf2" \
-                     "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
-  '';
+  postPatch =
+    lib.optionalString withFluidSynth ''
+      substituteInPlace src/music/fluidsynth.cpp \
+        --replace-fail "/usr/share/soundfonts/default.sf2" \
+                       "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
+    ''
+    # fixup_bundle expects the app bundle layout, which we don't use; the bundle is assembled in postInstall
+    # take the Info.plist copyright year from the release date instead of SOURCE_DATE_EPOCH (1980)
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace cmake/PackageBundle.cmake \
+        --replace-fail "fixup_bundle(" "message(STATUS " \
+        --replace-fail 'string(TIMESTAMP CURRENT_YEAR "%Y")' \
+                       "set(CURRENT_YEAR $(cut -f2 .ottdrev* | head -n1 | cut -c1-4))"
+    '';
 
   nativeBuildInputs = [
     cmake
@@ -87,6 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withFluidSynth fluidsynth;
 
+  # on darwin, upstream defaults to an app bundle layout and doesn't set a global data dir
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeBool "OPTION_INSTALL_FHS" true)
+    (lib.cmakeFeature "GLOBAL_DIR" "${placeholder "out"}/share/games/openttd")
+  ];
+
   doCheck = true;
   # regression tests need a graphics set
   preCheck = ''
@@ -107,6 +122,13 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withOpenMSX ''
     tar -xf ${finalAttrs.passthru.openmsx}/*.tar -C $out/share/games/openttd/baseset
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications/OpenTTD.app/Contents/{MacOS,Resources}
+    substitute Info.plist.in $out/Applications/OpenTTD.app/Contents/Info.plist \
+      --replace-fail "#CPACK_PACKAGE_VERSION#" "${finalAttrs.version}"
+    cp ../os/macosx/openttd.icns $out/Applications/OpenTTD.app/Contents/Resources/OpenTTD.icns
+    ln -s $out/bin/openttd $out/Applications/OpenTTD.app/Contents/MacOS/openttd
   '';
 
   doInstallCheck = true;
@@ -150,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
       jcumming
       fpletz
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "openttd";
     downloadPage = "https://www.openttd.org/downloads/openttd-releases/latest";
   };
```
