From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/43] pandoc-fignos: migrate to by-name
Date: Mon, 11 May 2026 22:15:40 +0000
Message-ID: <519173.patch.0556beba40c7@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/0556beba40c7d616057c17edcd7504acd157faae
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-fignos/package.nix | 35 +++++++++++++++++++++
 pkgs/tools/misc/pandoc-fignos/default.nix | 37 -----------------------
 pkgs/top-level/all-packages.nix           |  1 -
 3 files changed, 35 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-fignos/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-fignos/default.nix

diff --git a/pkgs/by-name/pa/pandoc-fignos/package.nix b/pkgs/by-name/pa/pandoc-fignos/package.nix
new file mode 100644
index 000000000000..b380649157e5
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-fignos/package.nix
@@ -0,0 +1,35 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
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
+    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering figures and figure references";
+    homepage = "https://github.com/tomduck/pandoc-fignos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ppenguin ];
+    mainProgram = "pandoc-fignos";
+  };
+}
diff --git a/pkgs/tools/misc/pandoc-fignos/default.nix b/pkgs/tools/misc/pandoc-fignos/default.nix
deleted file mode 100644
index 75ef5eb4559b..000000000000
--- a/pkgs/tools/misc/pandoc-fignos/default.nix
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
-    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering figures and figure references";
-    homepage = "https://github.com/tomduck/pandoc-fignos";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ppenguin ];
-    mainProgram = "pandoc-fignos";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a06773f8c97f..924a11d2c0e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,7 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-fignos = python3Packages.callPackage ../tools/misc/pandoc-fignos { };
   pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
 
