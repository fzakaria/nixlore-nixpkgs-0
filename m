From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxcom-extended: init at 8.7.1; openxcom: update, modernize
Date: Sun, 18 Oct 2026 20:52:32 +0000
Message-ID: <575042.c6255009039@nixpkgs.nixlore.dev>
In-Reply-To: <575042@nixpkgs.nixlore.dev>
References: <575042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575042#issuecomment-6255009039
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested both the vanilla and extended builds using X-COM: UFO Defense and Terror From the Deep data from Steam. Everything works as expected with my diff, with proper app bundles that look exactly as they should on darwin. On Linux, both also have proper icons and display text when no game data is found (more about that below).

The hook was originally using a low-resolution image, so I patched it to use the same icon as the /Applications one to make it feel more native. The font palette fix also works on Linux, but please test it again on your end! Additionally, openxcom used to fail to find openxcom.png, causing it to lack an icon on darwin. I fixed that, and later noticed Linux was also affected by the same bug, so it's resolved there too.

I also chose to rename extended because having both available under the same name could lead to data loss, since extended saves can corrupt vanilla saves. I'd rather users have to move their saves to the renamed folder (if switching from a non-nixpkgs extended build) than risk them losing their save files entirely.

**Full diff against the PR head (3 files, +128 −3)**
```diff
diff --git a/pkgs/by-name/op/openxcom-extended/package.nix b/pkgs/by-name/op/openxcom-extended/package.nix
index c1c6c8915a55..63ea5a11cae0 100644
--- a/pkgs/by-name/op/openxcom-extended/package.nix
+++ b/pkgs/by-name/op/openxcom-extended/package.nix
@@ -5,6 +5,7 @@
   cmake,
   common-updater-scripts,
   coreutils,
+  desktopToDarwinBundle,
   git,
   gnused,
   libGL,
@@ -33,10 +34,42 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SGLZGguLzBp4A4RpkpYzvjagNmxPpTzrLWblMwqE9OI=";
   };
 
+  patches = [
+    # Keep saves and options.cfg apart from openxcom's, which can't load OXCE
+    # saves. The original game files are still found in openxcom's user folder.
+    ./separate-user-folder.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  # The terminal font is blitted onto a surface with only 2 palette entries set.
+  # SDL 1.2 left the rest black, but sdl12-compat inherits SDL2's all-white
+  # default, so the glyphs map to an index the screen never gets a color for
+  # and the startup/error screen renders black on black.
+  postPatch = ''
+    substituteInPlace src/Engine/Font.cpp \
+      --replace-fail \
+        'image.surface = new Surface(s->w, s->h);' \
+        'image.surface = new Surface(s->w, s->h); { SDL_Color black[256] = {}; image.surface->setPalette(black, 0, 256); }'
+
+    # Install the data next to, not on top of, openxcom's, and look for it
+    # there in profiles too, so openxcom's data is never picked up instead
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'DATADIR}/openxcom"' 'DATADIR}/openxcom-extended"'
+    substituteInPlace src/Engine/CrossPlatform.cpp \
+      --replace-fail '"%s/openxcom/", dir' '"%s/openxcom-extended/", dir' \
+      --replace-fail '"/../share/openxcom/"' '"/../share/openxcom-extended/"'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Don't replace the Dock icon with the raw window icon, so macOS keeps
+    # showing the app bundle's icon, styled like other apps
+    substituteInPlace src/Engine/CrossPlatform.cpp \
+      --replace-fail 'SDL_WM_SetIcon(icon, NULL);' ""
+  '';
 
   buildInputs = [
     SDL_gfx
@@ -52,6 +85,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ (lib.cmakeBool "CREATE_BUNDLE" false) ];
 
+  # Rename everything that would collide with openxcom
+  postInstall = ''
+    mv $out/bin/openxcom $out/bin/openxcom-extended
+    mv $out/share/applications/openxcom.desktop $out/share/applications/openxcom-extended.desktop
+    substituteInPlace $out/share/applications/openxcom-extended.desktop \
+      --replace-fail 'Name=OpenXcom' 'Name=OpenXcom Extended' \
+      --replace-fail 'Exec=openxcom' 'Exec=openxcom-extended' \
+      --replace-fail 'Icon=openxcom' 'Icon=openxcom-extended'
+    for icon in $out/share/icons/hicolor/*/apps/openxcom.*; do
+      mv "$icon" "''${icon/openxcom./openxcom-extended.}"
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mv $out/share/man/man6/openxcom.6 $out/share/man/man6/openxcom-extended.6
+  '';
+
+  # desktopToDarwinBundle only scales up the 128x128 PNG, use upstream's icon
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp ${finalAttrs.src}/res/mac/AppIcon.icns "$out/Applications/OpenXcom Extended.app/Contents/Resources/openxcom-extended.icns"
+  '';
+
   doInstallCheck = !stdenv.hostPlatform.isDarwin;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-version";
@@ -96,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://openxcom.org/oxce/release/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ keenanweaver ];
-    mainProgram = "openxcom";
+    mainProgram = "openxcom-extended";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/op/openxcom-extended/separate-user-folder.patch b/pkgs/by-name/op/openxcom-extended/separate-user-folder.patch
new file mode 100644
index 000000000000..cd0994260ead
--- /dev/null
+++ b/pkgs/by-name/op/openxcom-extended/separate-user-folder.patch
@@ -0,0 +1,42 @@
+--- a/src/Engine/CrossPlatform.cpp
++++ b/src/Engine/CrossPlatform.cpp
+@@ -411,20 +411,20 @@
+ 	// Get user folders
+ 	if (char const *const xdg_data_home = getenv("XDG_DATA_HOME"))
+  	{
+-		snprintf(path, MAXPATHLEN, "%s/openxcom/", xdg_data_home);
++		snprintf(path, MAXPATHLEN, "%s/openxcom-extended/", xdg_data_home);
+  	}
+  	else
+  	{
+ #ifdef __APPLE__
+-		snprintf(path, MAXPATHLEN, "%s/Library/Application Support/OpenXcom/", home);
++		snprintf(path, MAXPATHLEN, "%s/Library/Application Support/OpenXcom Extended/", home);
+ #else
+-		snprintf(path, MAXPATHLEN, "%s/.local/share/openxcom/", home);
++		snprintf(path, MAXPATHLEN, "%s/.local/share/openxcom-extended/", home);
+ #endif
+  	}
+ 	list.push_back(path);
+ 
+ 	// Get old-style folder
+-	snprintf(path, MAXPATHLEN, "%s/.openxcom/", home);
++	snprintf(path, MAXPATHLEN, "%s/.openxcom-extended/", home);
+ 	list.push_back(path);
+ 
+ 	// Get working directory
+@@ -457,12 +457,12 @@
+ 	// Get config folders
+ 	if (char const *const xdg_config_home = getenv("XDG_CONFIG_HOME"))
+ 	{
+-		snprintf(path, MAXPATHLEN, "%s/openxcom/", xdg_config_home);
++		snprintf(path, MAXPATHLEN, "%s/openxcom-extended/", xdg_config_home);
+ 		return path;
+ 	}
+ 	else
+ 	{
+-		snprintf(path, MAXPATHLEN, "%s/.config/openxcom/", home);
++		snprintf(path, MAXPATHLEN, "%s/.config/openxcom-extended/", home);
+ 		return path;
+ 	}
+ #endif
diff --git a/pkgs/by-name/op/openxcom/package.nix b/pkgs/by-name/op/openxcom/package.nix
index a1086c770320..40bf6bd2418e 100644
--- a/pkgs/by-name/op/openxcom/package.nix
+++ b/pkgs/by-name/op/openxcom/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  desktopToDarwinBundle,
   libGL,
   libGLU,
   nix-update-script,
@@ -31,7 +32,30 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  # The terminal font is blitted onto a surface with only 2 palette entries set.
+  # SDL 1.2 left the rest black, but sdl12-compat inherits SDL2's all-white
+  # default, so the glyphs map to an index the screen never gets a color for
+  # and the startup/error screen renders black on black.
+  postPatch = ''
+    substituteInPlace src/Engine/Font.cpp \
+      --replace-fail \
+        'image.surface = new Surface(s->w, s->h);' \
+        'image.surface = new Surface(s->w, s->h); { SDL_Color black[256] = {}; image.surface->setPalette(black, 0, 256); }'
+
+    # The window icon is looked up before the file map is built, so it is never
+    # found; search the data folders directly instead
+    substituteInPlace src/Engine/Game.cpp \
+      --replace-fail 'FileMap::getFilePath("openxcom.png")' 'CrossPlatform::searchDataFile("common/openxcom.png")'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Don't replace the Dock icon with the raw window icon, so macOS keeps
+    # showing the app bundle's icon, styled like other apps
+    substituteInPlace src/Engine/CrossPlatform.cpp \
+      --replace-fail 'SDL_WM_SetIcon(icon, NULL);' ""
+  '';
 
   buildInputs = [
     SDL_gfx
@@ -47,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ (lib.cmakeBool "CREATE_BUNDLE" false) ];
 
+  # desktopToDarwinBundle only scales up the 128x128 PNG, use upstream's icon
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp ${finalAttrs.src}/res/mac/AppIcon.icns "$out/Applications/OpenXcom.app/Contents/Resources/openxcom.icns"
+  '';
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
```
