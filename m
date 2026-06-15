From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/38] pandoc-fignos: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:02 +0000
Message-ID: <532002.patch.85dee78e3752@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/85dee78e375201aa6a8497b5c9d8d7b17688bd9e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9abcd7e905b40017ee89bfeca10bdc3d06a4104d)
---
 pkgs/by-name/pa/pandoc-fignos/package.nix | 35 +++++++++++++++++++++++
 pkgs/tools/misc/pandoc-fignos/default.nix | 35 -----------------------
 pkgs/top-level/all-packages.nix           |  1 -
 3 files changed, 35 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-fignos/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-fignos/default.nix

diff --git a/pkgs/by-name/pa/pandoc-fignos/package.nix b/pkgs/by-name/pa/pandoc-fignos/package.nix
new file mode 100644
index 000000000000..eb257c306ae4
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-fignos/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-fignos";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tomduck";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-eDwAW0nLB4YqrWT3Ajt9bmX1A43wl+tOPm2St5VpCLk=";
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
+    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering figures and figure references";
+    homepage = "https://github.com/tomduck/pandoc-fignos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ppenguin ];
+    mainProgram = "pandoc-fignos";
+  };
+}
diff --git a/pkgs/tools/misc/pandoc-fignos/default.nix b/pkgs/tools/misc/pandoc-fignos/default.nix
deleted file mode 100644
index eb257c306ae4..000000000000
--- a/pkgs/tools/misc/pandoc-fignos/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pandoc-fignos";
-  version = "2.4.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tomduck";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-eDwAW0nLB4YqrWT3Ajt9bmX1A43wl+tOPm2St5VpCLk=";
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
-    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering figures and figure references";
-    homepage = "https://github.com/tomduck/pandoc-fignos";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ppenguin ];
-    mainProgram = "pandoc-fignos";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f8f74341845..bcf128a48e03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2803,7 +2803,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-fignos = callPackage ../tools/misc/pandoc-fignos { };
   pandoc-secnos = callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = callPackage ../tools/misc/pandoc-tablenos { };
 
