From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] keymapper: add darwin support
Date: Tue, 23 Jun 2026 17:44:05 +0000
Message-ID: <534678.patch.0fd476ea4ddd@nixpkgs.nixlore.dev>
In-Reply-To: <534678@nixpkgs.nixlore.dev>
References: <534678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534678/commits/0fd476ea4dddf3c35d5924e62c3d6d8d9fecc1b9
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (deepseek deepseek-v4-pro)
---
 .../0001-darwin-remove-fetchcontent.patch     | 20 ++++++
 .../0002-darwin-fix-launchd-paths.patch       | 10 +++
 pkgs/by-name/ke/keymapper/package.nix         | 64 ++++++++++++++++++-
 3 files changed, 91 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ke/keymapper/0001-darwin-remove-fetchcontent.patch
 create mode 100644 pkgs/by-name/ke/keymapper/0002-darwin-fix-launchd-paths.patch

diff --git a/pkgs/by-name/ke/keymapper/0001-darwin-remove-fetchcontent.patch b/pkgs/by-name/ke/keymapper/0001-darwin-remove-fetchcontent.patch
new file mode 100644
index 000000000000..e0ae57ec2bf0
--- /dev/null
+++ b/pkgs/by-name/ke/keymapper/0001-darwin-remove-fetchcontent.patch
@@ -0,0 +1,20 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -298,13 +298,13 @@ elseif(CMAKE_SYSTEM_NAME MATCHES "Darwin")
+     target_compile_definitions(keymapper PRIVATE ENABLE_COCOA)
+     target_link_libraries(keymapper "-framework Cocoa")
+   endif()
+ 
+-  include(FetchContent)
++  include_directories(@asio@/include)
++  if(FALSE)
+   FetchContent_Declare(asio
+     GIT_REPOSITORY "https://github.com/chriskohlhoff/asio"
+     GIT_TAG        1f53428 # 1.31.0
+   )
+   FetchContent_MakeAvailable(asio)
+-  include_directories(${asio_SOURCE_DIR}/asio/include)
++  endif()
+ 
+   include_directories(src/libs/Karabiner-DriverKit-VirtualHIDDevice/include)
+   target_link_libraries(keymapperd "-framework CoreFoundation" "-framework IOKit")
diff --git a/pkgs/by-name/ke/keymapper/0002-darwin-fix-launchd-paths.patch b/pkgs/by-name/ke/keymapper/0002-darwin-fix-launchd-paths.patch
new file mode 100644
index 000000000000..fdc88af11038
--- /dev/null
+++ b/pkgs/by-name/ke/keymapper/0002-darwin-fix-launchd-paths.patch
@@ -0,0 +1,10 @@
+--- a/extra/keymapper-launchd
++++ b/extra/keymapper-launchd
+@@ -39,5 +39,5 @@ keymapperd_as_agent_plist="$agents_path/$keymapperd_id.plist"
+ 
+ karabiner_id="org.pqrs.Karabiner-VirtualHIDDevice-Daemon"
+-karabiner_path="/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon"
++karabiner_path="@karabiner-dk@/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon"
+ karabiner_plist="$daemons_path/org.pqrs.Karabiner-VirtualHIDDevice.plist"
+-karabiner_manager_path="/Applications/.Karabiner-VirtualHIDDevice-Manager.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Manager"
++karabiner_manager_path="@karabiner-dk@/Applications/.Karabiner-VirtualHIDDevice-Manager.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Manager"
diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
index 79203c7d106a..ea85a9442c6c 100644
--- a/pkgs/by-name/ke/keymapper/package.nix
+++ b/pkgs/by-name/ke/keymapper/package.nix
@@ -13,6 +13,10 @@
   libxkbcommon,
   gtk3,
   libayatana-appindicator,
+  asio_1_32_0,
+  apple-sdk_15,
+  karabiner-dk,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,10 +30,32 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0GadjBGgawn0V+PV04R6ULmanNUF7R14N/jHhObcTzM=";
   };
 
+  # Darwin sandbox prevents downloads during build (FetchContent).
+  # Replace upstream's FetchContent_Declare for asio with a vendored copy
+  # and wrap the dead code in if(FALSE).
+  # The launchd script references hardcoded system paths for the Karabiner
+  # driver daemon; point them at the nix store instead.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '  include(FetchContent)' '  include_directories(${asio_1_32_0}/include)' \
+      --replace-fail '  FetchContent_Declare(asio' $'  if(FALSE)\n  FetchContent_Declare(asio' \
+      --replace-fail '  include_directories(''${asio_SOURCE_DIR}/asio/include)' '  endif()'
+
+    substituteInPlace extra/keymapper-launchd \
+      --replace-fail \
+        'karabiner_path="/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon"' \
+        'karabiner_path="${karabiner-dk}/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon"' \
+      --replace-fail \
+        'karabiner_manager_path="/Applications/.Karabiner-VirtualHIDDevice-Manager.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Manager"' \
+        'karabiner_manager_path="${karabiner-dk}/Applications/.Karabiner-VirtualHIDDevice-Manager.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Manager"'
+  '';
+
   # all the following must be in nativeBuildInputs
   nativeBuildInputs = [
     cmake
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     dbus
     wayland
     wayland-scanner
@@ -39,16 +65,48 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     gtk3
     libayatana-appindicator
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "VERSION" finalAttrs.version)
   ];
 
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    status=0
+    $out/bin/keymapper --help > keymapper-help.txt || status=$?
+    test "$status" -eq 1
+    grep -F 'Usage: keymapper [-options]' keymapper-help.txt > /dev/null
+
+    status=0
+    $out/bin/keymapperd --help > keymapperd-help.txt || status=$?
+    test "$status" -eq 1
+    grep -F 'Usage: keymapperd [-options]' keymapperd-help.txt > /dev/null
+
+    status=0
+    $out/bin/keymapperctl --help > keymapperctl-help.txt || status=$?
+    test "$status" -eq 2
+    grep -F 'Usage: keymapperctl [--operation]' keymapperctl-help.txt > /dev/null
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     changelog = "https://github.com/houmain/keymapper/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Cross-platform context-aware key remapper";
     homepage = "https://github.com/houmain/keymapper";
     license = lib.licenses.gpl3Only;
     mainProgram = "keymapper";
-    maintainers = [
-    ];
-    platforms = lib.platforms.linux;
+    maintainers = [ ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+
+  passthru = {
+    updateScript = nix-update-script { };
+    darwinDriver = karabiner-dk;
   };
 })
