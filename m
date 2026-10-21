From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dolphin-emu-primehack: move renaming into patch, also rename on darwin
Date: Wed, 21 Oct 2026 15:35:53 +0000
Message-ID: <576892.patch.06c51759354f@nixpkgs.nixlore.dev>
In-Reply-To: <576892@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892/commits/06c51759354f89984f02c9a265f97d1c5a2310b2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix       |  28 ++---
 .../dolphin-emu/primehack-rename-files.patch  | 105 ++++++++++++++++++
 2 files changed, 116 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 90fb6d9e1bae..eb7ede9c5c6f 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -78,6 +78,8 @@ let
         '';
       };
 
+      darwinAppName = "Dolphin";
+
       patches = [ ];
 
       versionTestAttrs = {
@@ -121,8 +123,13 @@ let
           url = "https://github.com/dolphin-emu/dolphin/commit/8328469f5e48ba455d97ad15ebb9289170a662aa.patch";
           hash = "sha256-Ua5UVOczVtovhJ2g9UdSq93jXEeP968wlaXBWaYwi/s=";
         })
+
+        # Rename everything that would collide with dolphin-emu
+        ./primehack-rename-files.patch
       ];
 
+      darwinAppName = "PrimeHack";
+
       versionTestAttrs = {
         command = "dolphin-emu-primehack-nogui --version";
         version = "PrimeHack";
@@ -132,7 +139,7 @@ let
         homepage = "https://github.com/shiiion/dolphin";
         changelog = "https://github.com/shiiion/dolphin/releases/tag/${finalAttrs.version}";
         description = "Dolphin fork with Metroid Prime Trilogy mouse and keyboard controls";
-        mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu-primehack";
+        mainProgram = if stdenv.hostPlatform.isDarwin then "PrimeHack" else "dolphin-emu-primehack";
         maintainers = with lib.maintainers; [ mistyttm ];
         teams = with lib.teams; [ gaming ];
       };
@@ -253,25 +260,12 @@ stdenv.mkDerivation (
       lib.optionalString stdenv.hostPlatform.isLinux ''
         install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
       ''
-      + lib.optionalString (isPrimehack && stdenv.hostPlatform.isLinux) ''
-        # Rename everything that would collide with dolphin-emu
-        mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
-        mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
-        mv $out/bin/dolphin-tool $out/bin/dolphin-tool-primehack
-        mv $out/share/man/man6/dolphin-emu.6 $out/share/man/man6/dolphin-emu-primehack.6
-        mv $out/share/man/man6/dolphin-emu-nogui.6 $out/share/man/man6/dolphin-emu-primehack-nogui.6
-        mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
-        mv $out/share/icons/hicolor/scalable/apps/dolphin-emu.svg $out/share/icons/hicolor/scalable/apps/dolphin-emu-primehack.svg
-        mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
-        substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop \
-          --replace-fail 'dolphin-emu' 'dolphin-emu-primehack' \
-          --replace-fail 'Dolphin Emulator' 'PrimeHack'
-      ''
       + lib.optionalString stdenv.hostPlatform.isDarwin ''
         # Only gets installed automatically if the standalone executable is used
+        appName=${variantInfo.darwinAppName}
         mkdir -p $out/Applications
-        cp -r ./Binaries/Dolphin.app $out/Applications
-        ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
+        cp -r ./Binaries/$appName.app $out/Applications
+        ln -s $out/Applications/$appName.app/Contents/MacOS/$appName $out/bin/$appName
       '';
 
     dontWrapGApps = true;
diff --git a/pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch b/pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch
new file mode 100644
index 000000000000..1f7c19219626
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch
@@ -0,0 +1,105 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2711a22..a24ece6 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -849,16 +849,16 @@ endif()
+ if(CMAKE_SYSTEM_NAME MATCHES "Linux|FreeBSD|OpenBSD")
+   # Install the application icon and menu item
+   install(FILES Data/dolphin-emu.svg
+-          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps)
++          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps RENAME dolphin-emu-primehack.svg)
+   install(FILES Data/dolphin-emu.png
+-          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/256x256/apps)
++          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/256x256/apps RENAME dolphin-emu-primehack.png)
+   install(FILES Data/dolphin-emu.desktop
+-          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications)
++          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications RENAME dolphin-emu-primehack.desktop)
+   # Install manpages
+   install(FILES Data/dolphin-emu.6
+-          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6)
++          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6 RENAME dolphin-emu-primehack.6)
+   install(FILES Data/dolphin-emu-nogui.6
+-          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6)
++          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6 RENAME dolphin-emu-primehack-nogui.6)
+ endif()
+ 
+ # packaging information
+diff --git a/Data/dolphin-emu.desktop b/Data/dolphin-emu.desktop
+index f44fe20..f073cbd 100644
+--- a/Data/dolphin-emu.desktop
++++ b/Data/dolphin-emu.desktop
+@@ -1,10 +1,10 @@
+ [Desktop Entry]
+ Version=1.0
+-Icon=dolphin-emu
+-Exec=dolphin-emu
++Icon=dolphin-emu-primehack
++Exec=dolphin-emu-primehack
+ Terminal=false
+ Type=Application
+ Categories=Game;Emulator;
+-Name=Dolphin Emulator
++Name=PrimeHack
+ GenericName=Wii/GameCube Emulator
+ Comment=A Wii/GameCube Emulator
+diff --git a/Source/Core/CMakeLists.txt b/Source/Core/CMakeLists.txt
+index b1c5a3a..f014c07 100644
+--- a/Source/Core/CMakeLists.txt
++++ b/Source/Core/CMakeLists.txt
+@@ -32,7 +32,7 @@ if (WIN32 AND ENABLE_AUTOUPDATE)
+ endif()
+ 
+ if (APPLE AND ENABLE_QT)
+-  set(DOLPHIN_MAC_BUNDLE "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/Dolphin.app")
++  set(DOLPHIN_MAC_BUNDLE "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/PrimeHack.app")
+ 
+   add_custom_target(build_final_bundle ALL
+     COMMAND ${CMAKE_COMMAND} -E remove_directory
+@@ -46,10 +46,10 @@ if (APPLE AND ENABLE_QT)
+     # so don't use the new executable name, and instead continue to use "Dolphin".
+     COMMAND ${CMAKE_COMMAND} -E rename
+     ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/DolphinQt
+-    ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/Dolphin
++    ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/PrimeHack
+ 
+     COMMAND plutil
+-    -replace CFBundleExecutable -string Dolphin
++    -replace CFBundleExecutable -string PrimeHack
+     ${DOLPHIN_MAC_BUNDLE}/Contents/Info.plist
+     
+     DEPENDS dolphin-emu)
+diff --git a/Source/Core/DolphinNoGUI/CMakeLists.txt b/Source/Core/DolphinNoGUI/CMakeLists.txt
+index 9dad1b5..3216578 100644
+--- a/Source/Core/DolphinNoGUI/CMakeLists.txt
++++ b/Source/Core/DolphinNoGUI/CMakeLists.txt
+@@ -31,7 +31,7 @@ if (WIN32)
+     OUTPUT_NAME      DolphinNoGUI
+   )
+ else()
+-  set_target_properties(dolphin-nogui PROPERTIES OUTPUT_NAME dolphin-emu-nogui)
++  set_target_properties(dolphin-nogui PROPERTIES OUTPUT_NAME dolphin-emu-primehack-nogui)
+ endif()
+ 
+ target_link_libraries(dolphin-nogui
+diff --git a/Source/Core/DolphinQt/CMakeLists.txt b/Source/Core/DolphinQt/CMakeLists.txt
+index e8581f2..7a11911 100644
+--- a/Source/Core/DolphinQt/CMakeLists.txt
++++ b/Source/Core/DolphinQt/CMakeLists.txt
+@@ -714,6 +714,7 @@ if(APPLE)
+     )
+   endif()
+ else()
++  set_target_properties(dolphin-emu PROPERTIES OUTPUT_NAME dolphin-emu-primehack)
+   install(TARGETS dolphin-emu RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
+ endif()
+ 
+diff --git a/Source/Core/DolphinTool/CMakeLists.txt b/Source/Core/DolphinTool/CMakeLists.txt
+index 562ba1d..8ec69f5 100644
+--- a/Source/Core/DolphinTool/CMakeLists.txt
++++ b/Source/Core/DolphinTool/CMakeLists.txt
+@@ -34,4 +34,5 @@ if(MSVC)
+ endif()
+ 
+ set(CPACK_PACKAGE_EXECUTABLES ${CPACK_PACKAGE_EXECUTABLES} dolphin-tool)
++set_target_properties(dolphin-tool PROPERTIES OUTPUT_NAME dolphin-tool-primehack)
+ install(TARGETS dolphin-tool RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
