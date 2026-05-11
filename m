From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/43] pandoc-eqnos: migrate to by-name
Date: Mon, 11 May 2026 22:15:39 +0000
Message-ID: <519173.patch.88a3e10e98a0@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/88a3e10e98a0d96e3e24b919513043069193bcd3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-eqnos/package.nix | 35 ++++++++++++++++++++++
 pkgs/tools/misc/pandoc-eqnos/default.nix | 37 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 35 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-eqnos/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-eqnos/default.nix

diff --git a/pkgs/by-name/pa/pandoc-eqnos/package.nix b/pkgs/by-name/pa/pandoc-eqnos/package.nix
new file mode 100644
index 000000000000..58e6c129a5a9
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-eqnos/package.nix
@@ -0,0 +1,35 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-eqnos";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tomduck";
+    repo = "pandoc-eqnos";
+    tag = version;
+    hash = "sha256-7GQdfGHhtQs6LZK+ZyMmcPSkoFfBWmATTMejMiFcS7Y=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.setuptools
+  ];
+
+  propagatedBuildInputs = [ python3Packages.pandoc-xnos ];
+
+  # Different pandoc executables are not available
+  doCheck = false;
+
+  meta = {
+    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering equations and equation references";
+    homepage = "https://github.com/tomduck/pandoc-eqnos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ppenguin ];
+    mainProgram = "pandoc-eqnos";
+  };
+}
diff --git a/pkgs/tools/misc/pandoc-eqnos/default.nix b/pkgs/tools/misc/pandoc-eqnos/default.nix
deleted file mode 100644
index 4c5521b1d7aa..000000000000
--- a/pkgs/tools/misc/pandoc-eqnos/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  buildPythonApplication,
-  fetchFromGitHub,
-  lib,
-  pandoc-xnos,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "pandoc-eqnos";
-  version = "2.5.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tomduck";
-    repo = "pandoc-eqnos";
-    tag = version;
-    hash = "sha256-7GQdfGHhtQs6LZK+ZyMmcPSkoFfBWmATTMejMiFcS7Y=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [ pandoc-xnos ];
-
-  # Different pandoc executables are not available
-  doCheck = false;
-
-  meta = {
-    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering equations and equation references";
-    homepage = "https://github.com/tomduck/pandoc-eqnos";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ppenguin ];
-    mainProgram = "pandoc-eqnos";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 894beb786edf..a06773f8c97f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,8 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  # pandoc-*nos is a filter suite, where pandoc-xnos has all functionality and the others are used for only specific functionality
-  pandoc-eqnos = python3Packages.callPackage ../tools/misc/pandoc-eqnos { };
   pandoc-fignos = python3Packages.callPackage ../tools/misc/pandoc-fignos { };
   pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
