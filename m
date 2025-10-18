From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] lpd8editor: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:51 +0000
Message-ID: <453254.patch.2bcd5978306b@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/2bcd5978306bb1e6eab88d890622e2cf8cfc07e0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/lpd8editor/default.nix | 42 -------------------
 pkgs/by-name/lp/lpd8editor/package.nix        | 41 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/audio/lpd8editor/default.nix
 create mode 100644 pkgs/by-name/lp/lpd8editor/package.nix

diff --git a/pkgs/applications/audio/lpd8editor/default.nix b/pkgs/applications/audio/lpd8editor/default.nix
deleted file mode 100644
index b5071a2c5a41..000000000000
--- a/pkgs/applications/audio/lpd8editor/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  qt5,
-  stdenv,
-  gitMinimal,
-  fetchFromGitHub,
-  cmake,
-  alsa-lib,
-  qttools,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lpd8editor";
-  version = "0.0.16";
-
-  src = fetchFromGitHub {
-    owner = "charlesfleche";
-    repo = "lpd8editor";
-    rev = "v${version}";
-    hash = "sha256-lRp2RhNiIf1VrryfKqYFSbKG3pktw3M7B49fXVoj+C8=";
-  };
-
-  buildInputs = [
-    qttools
-    alsa-lib
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    gitMinimal
-    qt5.wrapQtAppsHook
-  ];
-
-  meta = with lib; {
-    description = "Linux editor for the Akai LPD8";
-    homepage = "https://github.com/charlesfleche/lpd8editor";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pinpox ];
-    mainProgram = "lpd8editor";
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/lp/lpd8editor/package.nix b/pkgs/by-name/lp/lpd8editor/package.nix
new file mode 100644
index 000000000000..34a8c5a0b7f1
--- /dev/null
+++ b/pkgs/by-name/lp/lpd8editor/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  qt5,
+  stdenv,
+  gitMinimal,
+  fetchFromGitHub,
+  cmake,
+  alsa-lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lpd8editor";
+  version = "0.0.16";
+
+  src = fetchFromGitHub {
+    owner = "charlesfleche";
+    repo = "lpd8editor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lRp2RhNiIf1VrryfKqYFSbKG3pktw3M7B49fXVoj+C8=";
+  };
+
+  buildInputs = [
+    qt5.qttools
+    alsa-lib
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gitMinimal
+    qt5.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "Linux editor for the Akai LPD8";
+    homepage = "https://github.com/charlesfleche/lpd8editor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pinpox ];
+    mainProgram = "lpd8editor";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5e06085ea7e..51a91071871a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2778,8 +2778,6 @@ with pkgs;
 
   gemstash = callPackage ../development/tools/gemstash { };
 
-  lpd8editor = libsForQt5.callPackage ../applications/audio/lpd8editor { };
-
   lp_solve = callPackage ../applications/science/math/lp_solve {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
