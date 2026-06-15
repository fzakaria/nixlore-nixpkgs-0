From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/38] pandoc-secnos: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:03 +0000
Message-ID: <532002.patch.47c512b83e91@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/47c512b83e91c78c3832fdb2863759182bde96a6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b703eedd203eb83fe179728b12881dbec510ae0f)
---
 pkgs/by-name/pa/pandoc-secnos/package.nix     | 39 +++++++++++++++++++
 .../pa/pandoc-secnos/patch/fix-manifest.patch | 39 +++++++++++++++++++
 pkgs/tools/misc/pandoc-secnos/default.nix     | 39 -------------------
 .../pandoc-secnos/patch/fix-manifest.patch    | 39 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 78 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-secnos/package.nix
 create mode 100644 pkgs/by-name/pa/pandoc-secnos/patch/fix-manifest.patch
 delete mode 100644 pkgs/tools/misc/pandoc-secnos/default.nix
 delete mode 100644 pkgs/tools/misc/pandoc-secnos/patch/fix-manifest.patch

diff --git a/pkgs/by-name/pa/pandoc-secnos/package.nix b/pkgs/by-name/pa/pandoc-secnos/package.nix
new file mode 100644
index 000000000000..c32530bf5a32
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-secnos/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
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
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [ pandoc-xnos ];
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
index c32530bf5a32..000000000000
--- a/pkgs/tools/misc/pandoc-secnos/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  nativeBuildInputs = with python3Packages; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = with python3Packages; [ pandoc-xnos ];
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
index bcf128a48e03..bdc5023a2753 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2803,7 +2803,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-secnos = callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = callPackage ../tools/misc/pandoc-tablenos { };
 
   pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
