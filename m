From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] cockatrice: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:44 +0000
Message-ID: <482587.patch.c85197c3438a@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/c85197c3438ab43848cc1c29fa26c62e2dbaf7c0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/co/cockatrice/package.nix | 42 ++++++++++++++++++++++++
 pkgs/games/cockatrice/default.nix      | 45 --------------------------
 pkgs/top-level/all-packages.nix        |  4 ---
 3 files changed, 42 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/co/cockatrice/package.nix
 delete mode 100644 pkgs/games/cockatrice/default.nix

diff --git a/pkgs/by-name/co/cockatrice/package.nix b/pkgs/by-name/co/cockatrice/package.nix
new file mode 100644
index 000000000000..e070035d344c
--- /dev/null
+++ b/pkgs/by-name/co/cockatrice/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  qt5,
+  fetchFromGitHub,
+  cmake,
+  protobuf_21,
+}:
+let
+  protobuf = protobuf_21;
+in
+qt5.mkDerivation rec {
+  pname = "cockatrice";
+  version = "2025-04-03-Release-2.10.2";
+
+  src = fetchFromGitHub {
+    owner = "Cockatrice";
+    repo = "Cockatrice";
+    rev = version;
+    sha256 = "sha256-zXAK830SdGT3xN3ST8h9LLy/oWr4MH6TZf57gLfI0e8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtmultimedia
+    protobuf
+    qt5.qttools
+    qt5.qtwebsockets
+  ];
+
+  meta = {
+    homepage = "https://github.com/Cockatrice/Cockatrice";
+    description = "Cross-platform virtual tabletop for multiplayer card games";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ evanjs ];
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
deleted file mode 100644
index be79a61b87a2..000000000000
--- a/pkgs/games/cockatrice/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkDerivation,
-  cmake,
-  protobuf,
-  qtbase,
-  qtmultimedia,
-  qttools,
-  qtwebsockets,
-  wrapQtAppsHook,
-}:
-
-mkDerivation rec {
-  pname = "cockatrice";
-  version = "2025-04-03-Release-2.10.2";
-
-  src = fetchFromGitHub {
-    owner = "Cockatrice";
-    repo = "Cockatrice";
-    rev = version;
-    sha256 = "sha256-zXAK830SdGT3xN3ST8h9LLy/oWr4MH6TZf57gLfI0e8=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    protobuf
-    qttools
-    qtwebsockets
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  meta = {
-    homepage = "https://github.com/Cockatrice/Cockatrice";
-    description = "Cross-platform virtual tabletop for multiplayer card games";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ evanjs ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa3dd3e4e2eb..f7016f677632 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12193,10 +12193,6 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
-  cockatrice = libsForQt5.callPackage ../games/cockatrice {
-    protobuf = protobuf_21;
-  };
-
   construoBase = lowPrio (
     callPackage ../games/construo {
       libGL = null;
