From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/43] pandoc-secnos: migrate to by-name
Date: Mon, 11 May 2026 22:15:41 +0000
Message-ID: <519173.patch.fe5c7db3765a@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/fe5c7db3765aa8959f1bac7ce65cad5833c542cb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-secnos/package.nix     | 39 ++++++++++++++++++
 .../pa/pandoc-secnos/patch/fix-manifest.patch | 39 ++++++++++++++++++
 pkgs/tools/misc/pandoc-secnos/default.nix     | 41 -------------------
 .../pandoc-secnos/patch/fix-manifest.patch    | 39 ------------------
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 78 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-secnos/package.nix
 create mode 100644 pkgs/by-name/pa/pandoc-secnos/patch/fix-manifest.patch
 delete mode 100644 pkgs/tools/misc/pandoc-secnos/default.nix
 delete mode 100644 pkgs/tools/misc/pandoc-secnos/patch/fix-manifest.patch

diff --git a/pkgs/by-name/pa/pandoc-secnos/package.nix b/pkgs/by-name/pa/pandoc-secnos/package.nix
new file mode 100644
index 000000000000..e0f7b22a82f2
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-secnos/package.nix
@@ -0,0 +1,39 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-secnos";
+  version = "2.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tomduck";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-J9KLZvioYM3Pl2UXjrEgd4PuLTwCLYy9SsJIzgw5/jU=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.setuptools
+  ];
+
+  propagatedBuildInputs = [ python3Packages.pandoc-xnos ];
+
+  patches = [
+    ./patch/fix-manifest.patch
+  ];
+
+  # Different pandoc executables are not available
+  doCheck = false;
+
+  meta = {
+    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering sections and section references";
+    homepage = "https://github.com/tomduck/pandoc-secnos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ppenguin ];
+    mainProgram = "pandoc-secnos";
+  };
+}
diff --git a/pkgs/by-name/pa/pandoc-secnos/patch/fix-manifest.patch b/pkgs/by-name/pa/pandoc-secnos/patch/fix-manifest.patch
new file mode 100644
index 000000000000..782e5b5e07c7
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-secnos/patch/fix-manifest.patch
@@ -0,0 +1,39 @@
+From 165ee1f4c1208636254392335d34934dc50d273e Mon Sep 17 00:00:00 2001
+From: ppenguin <hieronymusv@gmail.com>
+Date: Tue, 15 Mar 2022 23:15:07 +0100
+Subject: [PATCH] fix setup.py to work in nixpkgs
+
+---
+ setup.py | 13 ++-----------
+ 1 file changed, 2 insertions(+), 11 deletions(-)
+
+diff --git a/setup.py b/setup.py
+index d705846..d7345a2 100644
+--- a/setup.py
++++ b/setup.py
+@@ -42,10 +42,10 @@
+ 
+     author='Thomas J. Duck',
+     author_email='tomduck@tomduck.ca',
+-    description='Equation number filter for pandoc',
++    description='Section number filter for pandoc',
+     long_description=DESCRIPTION,
+     license='GPL',
+-    keywords='pandoc equation numbers filter',
++    keywords='pandoc section numbers filter',
+     url='https://github.com/tomduck/pandoc-secnos',
+     download_url='https://github.com/tomduck/pandoc-secnos/tarball/' + \
+                  __version__,
+@@ -63,12 +63,3 @@
+         'Programming Language :: Python'
+         ]
+ )
+-
+-# Check that the pandoc-secnos script is on the PATH
+-if not shutil.which('pandoc-secnos'):
+-    msg = """
+-          ERROR: `pandoc-secnos` script not found. This will need to 
+-          be corrected.  If you need help, please file an Issue at
+-          https://github.com/tomduck/pandoc-secnos/issues.\n"""
+-    print(textwrap.dedent(msg))
+-    sys.exit(-1)
diff --git a/pkgs/tools/misc/pandoc-secnos/default.nix b/pkgs/tools/misc/pandoc-secnos/default.nix
deleted file mode 100644
index 70616ec5adc3..000000000000
--- a/pkgs/tools/misc/pandoc-secnos/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  buildPythonApplication,
-  fetchFromGitHub,
-  lib,
-  pandoc-xnos,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "pandoc-secnos";
-  version = "2.2.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tomduck";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-J9KLZvioYM3Pl2UXjrEgd4PuLTwCLYy9SsJIzgw5/jU=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [ pandoc-xnos ];
-
-  patches = [
-    ./patch/fix-manifest.patch
-  ];
-
-  # Different pandoc executables are not available
-  doCheck = false;
-
-  meta = {
-    description = "Standalone pandoc filter from the pandoc-xnos suite for numbering sections and section references";
-    homepage = "https://github.com/tomduck/pandoc-secnos";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ppenguin ];
-    mainProgram = "pandoc-secnos";
-  };
-}
diff --git a/pkgs/tools/misc/pandoc-secnos/patch/fix-manifest.patch b/pkgs/tools/misc/pandoc-secnos/patch/fix-manifest.patch
deleted file mode 100644
index 782e5b5e07c7..000000000000
--- a/pkgs/tools/misc/pandoc-secnos/patch/fix-manifest.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 165ee1f4c1208636254392335d34934dc50d273e Mon Sep 17 00:00:00 2001
-From: ppenguin <hieronymusv@gmail.com>
-Date: Tue, 15 Mar 2022 23:15:07 +0100
-Subject: [PATCH] fix setup.py to work in nixpkgs
-
----
- setup.py | 13 ++-----------
- 1 file changed, 2 insertions(+), 11 deletions(-)
-
-diff --git a/setup.py b/setup.py
-index d705846..d7345a2 100644
---- a/setup.py
-+++ b/setup.py
-@@ -42,10 +42,10 @@
- 
-     author='Thomas J. Duck',
-     author_email='tomduck@tomduck.ca',
--    description='Equation number filter for pandoc',
-+    description='Section number filter for pandoc',
-     long_description=DESCRIPTION,
-     license='GPL',
--    keywords='pandoc equation numbers filter',
-+    keywords='pandoc section numbers filter',
-     url='https://github.com/tomduck/pandoc-secnos',
-     download_url='https://github.com/tomduck/pandoc-secnos/tarball/' + \
-                  __version__,
-@@ -63,12 +63,3 @@
-         'Programming Language :: Python'
-         ]
- )
--
--# Check that the pandoc-secnos script is on the PATH
--if not shutil.which('pandoc-secnos'):
--    msg = """
--          ERROR: `pandoc-secnos` script not found. This will need to 
--          be corrected.  If you need help, please file an Issue at
--          https://github.com/tomduck/pandoc-secnos/issues.\n"""
--    print(textwrap.dedent(msg))
--    sys.exit(-1)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 924a11d2c0e1..ec6865b26f2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,7 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
 
   pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
