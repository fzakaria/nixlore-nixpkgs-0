From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] termdown: move to pkgs/by-name
Date: Tue, 12 May 2026 20:26:14 +0000
Message-ID: <519538.patch.eaf4196783d4@nixpkgs.nixlore.dev>
In-Reply-To: <519538@nixpkgs.nixlore.dev>
References: <519538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519538/commits/eaf4196783d416f6d07a960bf0c3ca5e322aec60
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/termdown/default.nix | 37 ---------------------
 pkgs/by-name/te/termdown/package.nix        | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/misc/termdown/default.nix
 create mode 100644 pkgs/by-name/te/termdown/package.nix

diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
deleted file mode 100644
index c3466e3fb20b..000000000000
--- a/pkgs/applications/misc/termdown/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "termdown";
-  version = "2.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "trehn";
-    repo = "termdown";
-    tag = finalAttrs.version;
-    hash = "sha256-G2YOAC+b++oQUicZcY28qVDy2XqW2SuzhXcVqeSQkh8=";
-  };
-
-  build-system = with python3Packages; [
-    hatchling
-  ];
-
-  dependencies = with python3Packages; [
-    art
-    pillow
-    python-dateutil
-  ];
-
-  meta = {
-    changelog = "https://github.com/trehn/termdown/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    description = "Starts a countdown to or from TIMESPEC";
-    mainProgram = "termdown";
-    longDescription = "Countdown timer and stopwatch in your terminal";
-    homepage = "https://github.com/trehn/termdown";
-    license = lib.licenses.gpl3;
-  };
-})
diff --git a/pkgs/by-name/te/termdown/package.nix b/pkgs/by-name/te/termdown/package.nix
new file mode 100644
index 000000000000..c3466e3fb20b
--- /dev/null
+++ b/pkgs/by-name/te/termdown/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "termdown";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "trehn";
+    repo = "termdown";
+    tag = finalAttrs.version;
+    hash = "sha256-G2YOAC+b++oQUicZcY28qVDy2XqW2SuzhXcVqeSQkh8=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    art
+    pillow
+    python-dateutil
+  ];
+
+  meta = {
+    changelog = "https://github.com/trehn/termdown/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Starts a countdown to or from TIMESPEC";
+    mainProgram = "termdown";
+    longDescription = "Countdown timer and stopwatch in your terminal";
+    homepage = "https://github.com/trehn/termdown";
+    license = lib.licenses.gpl3;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab6fd24cad2a..258fd9ed823b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10308,8 +10308,6 @@ with pkgs;
         stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_19.stdenv else stdenv;
       };
 
-  termdown = callPackage ../applications/misc/termdown { };
-
   terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
 
   inherit
