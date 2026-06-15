From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/38] pandoc-eqnos: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:01 +0000
Message-ID: <532002.patch.353d22bffe1f@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/353d22bffe1f7c0ec539ec866b2572c864cd4add
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bcc9690e99410bd7ef9474082b8d76de458931a)
---
 pkgs/by-name/pa/pandoc-eqnos/package.nix | 35 ++++++++++++++++++++++++
 pkgs/tools/misc/pandoc-eqnos/default.nix | 35 ------------------------
 pkgs/top-level/all-packages.nix          |  1 -
 3 files changed, 35 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-eqnos/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-eqnos/default.nix

diff --git a/pkgs/by-name/pa/pandoc-eqnos/package.nix b/pkgs/by-name/pa/pandoc-eqnos/package.nix
new file mode 100644
index 000000000000..edc639a84c7b
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-eqnos/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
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
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [ pandoc-xnos ];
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
index edc639a84c7b..000000000000
--- a/pkgs/tools/misc/pandoc-eqnos/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  nativeBuildInputs = with python3Packages; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = with python3Packages; [ pandoc-xnos ];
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
index ba89bdb0d201..9f8f74341845 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2803,7 +2803,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-eqnos = callPackage ../tools/misc/pandoc-eqnos { };
   pandoc-fignos = callPackage ../tools/misc/pandoc-fignos { };
   pandoc-secnos = callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = callPackage ../tools/misc/pandoc-tablenos { };
