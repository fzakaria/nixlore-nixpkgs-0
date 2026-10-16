From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openxcom-extended: add darwin support
Date: Fri, 16 Oct 2026 23:52:17 +0000
Message-ID: <575042.patch.008eea7d89ec@nixpkgs.nixlore.dev>
In-Reply-To: <575042@nixpkgs.nixlore.dev>
References: <575042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575042/commits/008eea7d89ecc72295564096dff24b8da213cd4a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate `openxcom` and `openxcom-extended` data dirs
---
 pkgs/by-name/op/openxcom-extended/package.nix | 75 +++++++++++++++++--
 .../separate-user-folder.patch                | 42 +++++++++++
 pkgs/by-name/op/openxcom/package.nix          | 36 ++++++++-
 3 files changed, 144 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/op/openxcom-extended/separate-user-folder.patch

diff --git a/pkgs/by-name/op/openxcom-extended/package.nix b/pkgs/by-name/op/openxcom-extended/package.nix
index 71dcfabcbbff..e799680e3d4b 100644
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
@@ -33,22 +34,79 @@ stdenv.mkDerivation (finalAttrs: {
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
-    libGL
-    libGLU
     SDL_gfx
     SDL_image
     SDL_mixer
     sdl12-compat
     zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libGLU
   ];
 
-  doInstallCheck = true;
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ (lib.cmakeBool "CREATE_BUNDLE" false) ];
+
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
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-version";
 
@@ -91,8 +149,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://openxcom.org/";
     downloadPage = "https://openxcom.org/oxce/release/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ keenanweaver ];
-    mainProgram = "openxcom";
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      keenanweaver
+      iedame
+    ];
+    mainProgram = "openxcom-extended";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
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
index a1086c770320..359af78efc97 100644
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
@@ -62,7 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://openxcom.org";
     downloadPage = "https://openxcom.org/download/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ keenanweaver ];
+    maintainers = with lib.maintainers; [
+      keenanweaver
+      iedame
+    ];
     mainProgram = "openxcom";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
