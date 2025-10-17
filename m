From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pro-office-calculator: move to by-name
Date: Fri, 17 Oct 2025 18:20:20 +0000
Message-ID: <453003.patch.08532c3ee6bf@nixpkgs.nixlore.dev>
In-Reply-To: <453003@nixpkgs.nixlore.dev>
References: <453003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453003/commits/08532c3ee6bf40104a57ee6ea782d62ffc4f2843
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/pro-office-calculator/package.nix      | 37 +++++++++++++++++++
 pkgs/games/pro-office-calculator/default.nix  | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pr/pro-office-calculator/package.nix
 delete mode 100644 pkgs/games/pro-office-calculator/default.nix

diff --git a/pkgs/by-name/pr/pro-office-calculator/package.nix b/pkgs/by-name/pr/pro-office-calculator/package.nix
new file mode 100644
index 000000000000..88894e2fb99d
--- /dev/null
+++ b/pkgs/by-name/pr/pro-office-calculator/package.nix
@@ -0,0 +1,37 @@
+{
+  mkDerivation,
+  lib,
+  fetchFromGitHub,
+  tinyxml-2,
+  cmake,
+  qtbase,
+  qtmultimedia,
+}:
+mkDerivation rec {
+  version = "1.0.13";
+  pname = "pro-office-calculator";
+
+  src = fetchFromGitHub {
+    owner = "RobJinman";
+    repo = "pro_office_calc";
+    rev = "v${version}";
+    sha256 = "1v75cysargmp4fk7px5zgib1p6h5ya4w39rndbzk614fcnv0iipd";
+  };
+
+  buildInputs = [
+    qtbase
+    qtmultimedia
+    tinyxml-2
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Completely normal office calculator";
+    mainProgram = "procalc";
+    homepage = "https://proofficecalculator.com/";
+    maintainers = [ maintainers.pmiddend ];
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/games/pro-office-calculator/default.nix b/pkgs/games/pro-office-calculator/default.nix
deleted file mode 100644
index 88894e2fb99d..000000000000
--- a/pkgs/games/pro-office-calculator/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  tinyxml-2,
-  cmake,
-  qtbase,
-  qtmultimedia,
-}:
-mkDerivation rec {
-  version = "1.0.13";
-  pname = "pro-office-calculator";
-
-  src = fetchFromGitHub {
-    owner = "RobJinman";
-    repo = "pro_office_calc";
-    rev = "v${version}";
-    sha256 = "1v75cysargmp4fk7px5zgib1p6h5ya4w39rndbzk614fcnv0iipd";
-  };
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    tinyxml-2
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    description = "Completely normal office calculator";
-    mainProgram = "procalc";
-    homepage = "https://proofficecalculator.com/";
-    maintainers = [ maintainers.pmiddend ];
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfb14a45b91d..26f21d514c44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13260,8 +13260,6 @@ with pkgs;
 
   fmodex = callPackage ../games/doom-ports/zandronum/fmod.nix { };
 
-  pro-office-calculator = libsForQt5.callPackage ../games/pro-office-calculator { };
-
   qgo = libsForQt5.callPackage ../games/qgo { };
 
   anki = callPackage ../games/anki {
