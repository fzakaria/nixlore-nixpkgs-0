From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mellowplayer: modernize, move to by-name/
Date: Mon, 20 Oct 2025 23:38:49 +0000
Message-ID: <454022.patch.edbee176145c@nixpkgs.nixlore.dev>
In-Reply-To: <454022@nixpkgs.nixlore.dev>
References: <454022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454022/commits/edbee176145c3fb101c111b405eab82bd4aadef4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/mellowplayer/default.nix            | 80 -------------------
 pkgs/by-name/me/mellowplayer/package.nix      | 77 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 77 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/audio/mellowplayer/default.nix
 create mode 100644 pkgs/by-name/me/mellowplayer/package.nix

diff --git a/pkgs/applications/audio/mellowplayer/default.nix b/pkgs/applications/audio/mellowplayer/default.nix
deleted file mode 100644
index 418e80e15c20..000000000000
--- a/pkgs/applications/audio/mellowplayer/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  cmake,
-  fetchFromGitLab,
-  lib,
-  libnotify,
-  mkDerivation,
-  pkg-config,
-  qtbase,
-  qtdeclarative,
-  qtgraphicaleffects,
-  qtquickcontrols2,
-  qttools,
-  qtwebengine,
-  stdenv,
-}:
-
-mkDerivation rec {
-  pname = "MellowPlayer";
-  version = "3.6.8";
-
-  src = fetchFromGitLab {
-    owner = "ColinDuquesnoy";
-    repo = "MellowPlayer";
-    rev = version;
-    hash = "sha256-rsF2xQet7U8d4oGU/HgghvE3vvmkxjlGXPBlLD9mWTk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    libnotify
-    qtbase
-    qtdeclarative
-    qtgraphicaleffects
-    qtquickcontrols2
-    qttools
-    qtwebengine
-  ];
-
-  doCheck = true;
-
-  cmakeFlags = [ "-DBUILD_TESTS=ON" ];
-
-  preCheck = ''
-    # Running the tests requires a location at the home directory for logging.
-    export HOME="$NIX_BUILD_TOP/home"
-    mkdir -p "$HOME/.local/share/MellowPlayer.Tests/MellowPlayer.Tests/Logs"
-
-    # Without this, the tests fail because they cannot create the QT Window
-    export QT_QPA_PLATFORM=offscreen
-  ''
-  # TODO: The tests are failing because it can't locate QT plugins. Is there a better way to do this?
-  + (builtins.concatStringsSep "\n" (
-    lib.lists.flatten (
-      map (pkg: [
-        (lib.optionalString (pkg ? qtPluginPrefix) ''
-          export QT_PLUGIN_PATH="${pkg}/${pkg.qtPluginPrefix}"''${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
-        '')
-
-        (lib.optionalString (pkg ? qtQmlPrefix) ''
-          export QML2_IMPORT_PATH="${pkg}/${pkg.qtQmlPrefix}"''${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
-        '')
-      ]) buildInputs
-    )
-  ));
-
-  meta = with lib; {
-    inherit (qtbase.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin; # test build fails, but the project is not maintained anymore
-
-    description = "Cloud music integration for your desktop";
-    mainProgram = "MellowPlayer";
-    homepage = "https://gitlab.com/ColinDuquesnoy/MellowPlayer";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ kalbasit ];
-  };
-}
diff --git a/pkgs/by-name/me/mellowplayer/package.nix b/pkgs/by-name/me/mellowplayer/package.nix
new file mode 100644
index 000000000000..77cbb61832d9
--- /dev/null
+++ b/pkgs/by-name/me/mellowplayer/package.nix
@@ -0,0 +1,77 @@
+{
+  cmake,
+  fetchFromGitLab,
+  lib,
+  libnotify,
+  pkg-config,
+  stdenv,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "MellowPlayer";
+  version = "3.6.8";
+
+  src = fetchFromGitLab {
+    owner = "ColinDuquesnoy";
+    repo = "MellowPlayer";
+    tag = finalAttrs.version;
+    hash = "sha256-rsF2xQet7U8d4oGU/HgghvE3vvmkxjlGXPBlLD9mWTk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libnotify
+  ]
+  ++ (with libsForQt5; [
+    qtbase
+    qtdeclarative
+    qtgraphicaleffects
+    qtquickcontrols2
+    qttools
+    qtwebengine
+  ]);
+
+  doCheck = true;
+
+  cmakeFlags = [ "-DBUILD_TESTS=ON" ];
+
+  preCheck = ''
+    # Running the tests requires a location at the home directory for logging.
+    export HOME="$NIX_BUILD_TOP/home"
+    mkdir -p "$HOME/.local/share/MellowPlayer.Tests/MellowPlayer.Tests/Logs"
+
+    # Without this, the tests fail because they cannot create the QT Window
+    export QT_QPA_PLATFORM=offscreen
+  ''
+  # TODO: The tests are failing because it can't locate QT plugins. Is there a better way to do this?
+  + (builtins.concatStringsSep "\n" (
+    lib.lists.flatten (
+      map (pkg: [
+        (lib.optionalString (pkg ? qtPluginPrefix) ''
+          export QT_PLUGIN_PATH="${pkg}/${pkg.qtPluginPrefix}"''${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
+        '')
+
+        (lib.optionalString (pkg ? qtQmlPrefix) ''
+          export QML2_IMPORT_PATH="${pkg}/${pkg.qtQmlPrefix}"''${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
+        '')
+      ]) finalAttrs.buildInputs
+    )
+  ));
+
+  meta = {
+    inherit (libsForQt5.qtbase.meta) platforms;
+    broken = stdenv.hostPlatform.isDarwin; # test build fails, but the project is not maintained anymore
+
+    description = "Cloud music integration for your desktop";
+    mainProgram = "MellowPlayer";
+    homepage = "https://gitlab.com/ColinDuquesnoy/MellowPlayer";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ kalbasit ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77425fcf52c9..e0a5f44fe3f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2383,8 +2383,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  mellowplayer = libsForQt5.callPackage ../applications/audio/mellowplayer { };
-
   circus = with python310Packages; toPythonApplication circus;
 
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
