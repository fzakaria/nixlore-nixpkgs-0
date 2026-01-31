From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] kemai: move to by-name
Date: Sat, 31 Jan 2026 21:26:36 +0000
Message-ID: <485734.patch.0a87aeddc98a@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/0a87aeddc98a8e839228e58ad163d14ca79495cb
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kemai/default.nix | 83 ------------------------
 pkgs/by-name/ke/kemai/package.nix        | 76 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 76 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/applications/misc/kemai/default.nix
 create mode 100644 pkgs/by-name/ke/kemai/package.nix

diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
deleted file mode 100644
index 7f3374ac0860..000000000000
--- a/pkgs/applications/misc/kemai/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  # buildInputs
-  libxscrnsaver,
-  magic-enum,
-
-  # nativeBuildInputs
-  qtbase,
-  qtconnectivity,
-  qtlanguageserver,
-  qttools,
-  range-v3,
-  spdlog,
-  qtwayland,
-
-  # nativeBuildInputs
-  cmake,
-  wrapQtAppsHook,
-
-  # passthru
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kemai";
-  version = "0.11.1";
-
-  src = fetchFromGitHub {
-    owner = "AlexandrePTJ";
-    repo = "kemai";
-    tag = finalAttrs.version;
-    hash = "sha256-2Cyrd0fKaEHkDaKF8lFwuoLvl6553rp3ET2xLUUrTnk=";
-  };
-
-  postPatch = ''
-    substituteInPlace \
-      src/client/parser.cpp \
-      src/client/kimaiCache.cpp \
-      --replace-fail \
-        "#include <magic_enum.hpp>" \
-        "#include <magic_enum/magic_enum.hpp>"
-  '';
-
-  buildInputs = [
-    libxscrnsaver
-    magic-enum
-    qtbase
-    qtconnectivity
-    qtlanguageserver
-    qttools
-    range-v3
-    spdlog
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;
-
-  cmakeFlags = [
-    (lib.cmakeBool "KEMAI_ENABLE_UPDATE_CHECK" false)
-    (lib.cmakeBool "KEMAI_BUILD_LOCAL_DEPENDENCIES" false)
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Kimai desktop client written in QT6";
-    homepage = "https://github.com/AlexandrePTJ/kemai";
-    changelog = "https://github.com/AlexandrePTJ/kemai/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ poelzi ];
-    platforms = lib.platforms.unix;
-    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
-    mainProgram = "Kemai";
-  };
-})
diff --git a/pkgs/by-name/ke/kemai/package.nix b/pkgs/by-name/ke/kemai/package.nix
new file mode 100644
index 000000000000..895f16fe3afa
--- /dev/null
+++ b/pkgs/by-name/ke/kemai/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # buildInputs
+  libxscrnsaver,
+  magic-enum,
+  qt6,
+  range-v3,
+  spdlog,
+
+  # nativeBuildInputs
+  cmake,
+
+  # passthru
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kemai";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "AlexandrePTJ";
+    repo = "kemai";
+    tag = finalAttrs.version;
+    hash = "sha256-2Cyrd0fKaEHkDaKF8lFwuoLvl6553rp3ET2xLUUrTnk=";
+  };
+
+  postPatch = ''
+    substituteInPlace \
+      src/client/parser.cpp \
+      src/client/kimaiCache.cpp \
+      --replace-fail \
+        "#include <magic_enum.hpp>" \
+        "#include <magic_enum/magic_enum.hpp>"
+  '';
+
+  buildInputs = [
+    libxscrnsaver
+    magic-enum
+    qt6.qtbase
+    qt6.qtconnectivity
+    qt6.qtlanguageserver
+    qt6.qttools
+    range-v3
+    spdlog
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
+
+  cmakeFlags = [
+    (lib.cmakeBool "KEMAI_ENABLE_UPDATE_CHECK" false)
+    (lib.cmakeBool "KEMAI_BUILD_LOCAL_DEPENDENCIES" false)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Kimai desktop client written in QT6";
+    homepage = "https://github.com/AlexandrePTJ/kemai";
+    changelog = "https://github.com/AlexandrePTJ/kemai/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ poelzi ];
+    platforms = lib.platforms.unix;
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
+    mainProgram = "Kemai";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97b383917ba1..61aaa93e7bbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9975,8 +9975,6 @@ with pkgs;
 
   gtk-pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { withGtk3 = true; };
 
-  kemai = qt6Packages.callPackage ../applications/misc/kemai { };
-
   jetbrains = (
     recurseIntoAttrs (
       callPackages ../applications/editors/jetbrains {
