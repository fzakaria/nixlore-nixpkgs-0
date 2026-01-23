From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] python3Packages.auditwheel: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:39 +0000
Message-ID: <482889.patch.3d0246a4e195@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/3d0246a4e19578cd58241c25d2e3abf29a09e539
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auditwheel/package.nix        |  4 ++
 pkgs/by-name/au/auditwheel/unwrapped.nix      | 72 +++++++++++++++++++
 .../python-modules/auditwheel/default.nix     | 72 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 77 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/au/auditwheel/package.nix
 create mode 100644 pkgs/by-name/au/auditwheel/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/auditwheel/default.nix

diff --git a/pkgs/by-name/au/auditwheel/package.nix b/pkgs/by-name/au/auditwheel/package.nix
new file mode 100644
index 000000000000..2ba1bf3d9d66
--- /dev/null
+++ b/pkgs/by-name/au/auditwheel/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.auditwheel
diff --git a/pkgs/by-name/au/auditwheel/unwrapped.nix b/pkgs/by-name/au/auditwheel/unwrapped.nix
new file mode 100644
index 000000000000..bc897e98f084
--- /dev/null
+++ b/pkgs/by-name/au/auditwheel/unwrapped.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools-scm,
+  pyelftools,
+  packaging,
+  pretend,
+  pytestCheckHook,
+  # non-python dependencies
+  bzip2,
+  gnutar,
+  patchelf,
+  unzip,
+}:
+
+buildPythonPackage rec {
+  pname = "auditwheel";
+  version = "6.6.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-J387MVrQsE3wor4tEmw/05kwvCZd8PlYnXjJcP8G9Ss=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    packaging
+    pyelftools
+  ];
+
+  nativeCheckInputs = [
+    pretend
+    pytestCheckHook
+  ];
+
+  # Integration tests require docker and networking
+  disabledTestPaths = [ "tests/integration" ];
+
+  # Ensure that there are no undeclared deps
+  postCheck = ''
+    PATH= PYTHONPATH= $out/bin/auditwheel --version > /dev/null
+  '';
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      bzip2
+      gnutar
+      patchelf
+      unzip
+    ])
+  ];
+
+  meta = {
+    changelog = "https://github.com/pypa/auditwheel/blob/${version}/CHANGELOG.md";
+    description = "Auditing and relabeling cross-distribution Linux wheels";
+    homepage = "https://github.com/pypa/auditwheel";
+    license = with lib.licenses; [
+      mit # auditwheel and nibabel
+      bsd2 # from https://github.com/matthew-brett/delocate
+      bsd3 # from https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-projects/pax-utils/lddtree.py
+    ];
+    mainProgram = "auditwheel";
+    maintainers = with lib.maintainers; [ davhau ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
deleted file mode 100644
index bc897e98f084..000000000000
--- a/pkgs/development/python-modules/auditwheel/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-  pyelftools,
-  packaging,
-  pretend,
-  pytestCheckHook,
-  # non-python dependencies
-  bzip2,
-  gnutar,
-  patchelf,
-  unzip,
-}:
-
-buildPythonPackage rec {
-  pname = "auditwheel";
-  version = "6.6.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-J387MVrQsE3wor4tEmw/05kwvCZd8PlYnXjJcP8G9Ss=";
-  };
-
-  build-system = [ setuptools-scm ];
-
-  dependencies = [
-    packaging
-    pyelftools
-  ];
-
-  nativeCheckInputs = [
-    pretend
-    pytestCheckHook
-  ];
-
-  # Integration tests require docker and networking
-  disabledTestPaths = [ "tests/integration" ];
-
-  # Ensure that there are no undeclared deps
-  postCheck = ''
-    PATH= PYTHONPATH= $out/bin/auditwheel --version > /dev/null
-  '';
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [
-      bzip2
-      gnutar
-      patchelf
-      unzip
-    ])
-  ];
-
-  meta = {
-    changelog = "https://github.com/pypa/auditwheel/blob/${version}/CHANGELOG.md";
-    description = "Auditing and relabeling cross-distribution Linux wheels";
-    homepage = "https://github.com/pypa/auditwheel";
-    license = with lib.licenses; [
-      mit # auditwheel and nibabel
-      bsd2 # from https://github.com/matthew-brett/delocate
-      bsd3 # from https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-projects/pax-utils/lddtree.py
-    ];
-    mainProgram = "auditwheel";
-    maintainers = with lib.maintainers; [ davhau ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4352662f85d3..d86c2ab690ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -987,8 +987,6 @@ with pkgs;
   alice-tools-qt5 = alice-tools.override { withQt5 = true; };
   alice-tools-qt6 = alice-tools.override { withQt6 = true; };
 
-  auditwheel = with python3Packages; toPythonApplication auditwheel;
-
   btrsync = with python3Packages; toPythonApplication btrsync;
 
   davinci-resolve-studio = callPackage ../by-name/da/davinci-resolve/package.nix {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe2dbb8b794e..4dd58feca767 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1227,7 +1227,7 @@ self: super: with self; {
 
   auditok = callPackage ../development/python-modules/auditok { };
 
-  auditwheel = callPackage ../development/python-modules/auditwheel {
+  auditwheel = callPackage ../by-name/au/auditwheel/unwrapped.nix {
     inherit (pkgs)
       bzip2
       gnutar
