From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/43] pandoc-tablenos: migrate to by-name
Date: Mon, 11 May 2026 22:15:42 +0000
Message-ID: <519173.patch.67486182e503@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/67486182e5036ec8652fadaf8f46a6d41a9cfc01
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-tablenos/package.nix | 35 +++++++++++++++++++
 pkgs/tools/misc/pandoc-tablenos/default.nix | 37 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 35 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-tablenos/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-tablenos/default.nix

diff --git a/pkgs/by-name/pa/pandoc-tablenos/package.nix b/pkgs/by-name/pa/pandoc-tablenos/package.nix
new file mode 100644
index 000000000000..6b4b83a1efdf
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-tablenos/package.nix
@@ -0,0 +1,35 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-tablenos";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tomduck";
+    repo = "pandoc-tablenos";
+    tag = version;
+    hash = "sha256-FwzsRziY3PoySo9hIFuLw6tOO9oQij6oQEyoY8HgnII=";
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
+    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering tables and table references";
+    homepage = "https://github.com/tomduck/pandoc-tablenos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ppenguin ];
+    mainProgram = "pandoc-tablenos";
+  };
+}
diff --git a/pkgs/tools/misc/pandoc-tablenos/default.nix b/pkgs/tools/misc/pandoc-tablenos/default.nix
deleted file mode 100644
index f8202cd8f695..000000000000
--- a/pkgs/tools/misc/pandoc-tablenos/default.nix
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
-  pname = "pandoc-tablenos";
-  version = "2.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tomduck";
-    repo = "pandoc-tablenos";
-    tag = version;
-    hash = "sha256-FwzsRziY3PoySo9hIFuLw6tOO9oQij6oQEyoY8HgnII=";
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
-    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering tables and table references";
-    homepage = "https://github.com/tomduck/pandoc-tablenos";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ppenguin ];
-    mainProgram = "pandoc-tablenos";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec6865b26f2d..0e34eb13413e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,8 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
-
   pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
 
   nifskope = libsForQt5.callPackage ../tools/graphics/nifskope { };
