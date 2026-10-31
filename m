From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cxx: rename from pycxx
Date: Sat, 31 Oct 2026 15:49:23 +0000
Message-ID: <581449.patch.49eafd5de7ba@nixpkgs.nixlore.dev>
In-Reply-To: <581449@nixpkgs.nixlore.dev>
References: <581449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581449/commits/49eafd5de7bac6440ef78ead7e99ab5c284ca56f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 .../python-modules/cxx/default.nix            | 40 +++++++++++++++++++
 .../python-modules/pycxx/default.nix          | 40 -------------------
 .../python-modules/pysvn/default.nix          |  6 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 46 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/python-modules/cxx/default.nix
 delete mode 100644 pkgs/development/python-modules/pycxx/default.nix

diff --git a/pkgs/development/python-modules/cxx/default.nix b/pkgs/development/python-modules/cxx/default.nix
new file mode 100644
index 000000000000..0ba4d0d22c00
--- /dev/null
+++ b/pkgs/development/python-modules/cxx/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  setuptools,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "cxx";
+  version = "7.1.8";
+  pyproject = true;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/cxx/CXX/PyCXX%20V${version}/pycxx-${version}.tar.gz";
+    hash = "sha256-S5Hh4RQcI/vVA532NcS7bnVjIWhUj1a4POF3GTwMmMY=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  build-system = [ setuptools ];
+
+  postInstall = ''
+    mkdir -p $dev/include
+    mv $out/include/${python.libPrefix}*/* $dev/include
+    ln -s $dev/include/cxx $dev/include/CXX # pysvn compat
+    mv $out/CXX $dev/src
+    sed -i "s|Src|$dev/src|" $dev/src/cxxextensions.c $dev/src/cxxsupport.cxx
+  '';
+
+  meta = {
+    description = "Set of classes to help create extensions of Python in the C++ language";
+    homepage = "https://sourceforge.net/projects/cxx/";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/pycxx/default.nix b/pkgs/development/python-modules/pycxx/default.nix
deleted file mode 100644
index 4cf668375ed7..000000000000
--- a/pkgs/development/python-modules/pycxx/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchurl,
-  setuptools,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "pycxx";
-  version = "7.1.8";
-  pyproject = true;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/cxx/CXX/PyCXX%20V${version}/pycxx-${version}.tar.gz";
-    hash = "sha256-S5Hh4RQcI/vVA532NcS7bnVjIWhUj1a4POF3GTwMmMY=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  build-system = [ setuptools ];
-
-  postInstall = ''
-    mkdir -p $dev/include
-    mv $out/include/${python.libPrefix}*/* $dev/include
-    ln -s $dev/include/cxx $dev/include/CXX # pysvn compat
-    mv $out/CXX $dev/src
-    sed -i "s|Src|$dev/src|" $dev/src/cxxextensions.c $dev/src/cxxsupport.cxx
-  '';
-
-  meta = {
-    description = "Set of classes to help create extensions of Python in the C++ language";
-    homepage = "https://sourceforge.net/projects/cxx/";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index dba40e596a18..53fce6cd8633 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -8,7 +8,7 @@
   aprutil,
   bash,
   gcc,
-  pycxx,
+  cxx,
   subversion,
 }:
 
@@ -37,9 +37,9 @@ buildPythonPackage rec {
     ${python.pythonOnBuildForHost.interpreter} setup.py configure \
       --apr-inc-dir=${apr.dev}/include \
       --apu-inc-dir=${aprutil.dev}/include \
-      --pycxx-dir=${pycxx.dev}/include \
+      --pycxx-dir=${cxx.dev}/include \
       --svn-inc-dir=${subversion.dev}/include/subversion-1 \
-      --pycxx-src-dir=${pycxx.dev}/src \
+      --pycxx-src-dir=${cxx.dev}/src \
       --apr-lib-dir=${apr.out}/lib \
       --svn-lib-dir=${subversion.out}/lib \
       --svn-bin-dir=${subversion.out}/bin
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6724a4add2f..c32c656fbb15 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -548,6 +548,7 @@ mapAliases {
   pycategories = throw "'pycategories' has been removed as it was broken and unmaintained"; # added 2025-11-08
   PyChromecast = throw "'PyChromecast' has been renamed to/replaced by 'pychromecast'"; # Converted to throw 2025-10-29
   pycrc = throw "'pycrc' has been removed because its source is unavailable"; # Added 2025-12-22
+  pycxx = cxx; # Added 2026-10-31
   pydns = throw "'pydns' has been renamed to/replaced by 'py3dns'"; # Converted to throw 2025-10-29
   pyechonest = throw "pyechonest was removed because it was broken and unmaintained"; # added 2025-08-26
   pyeiscp = throw "'pyeiscp' was removed because it was an unmaintained leaf package."; # added 2026-01-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a1b1fc58fa9..b5baae667896 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3983,6 +3983,8 @@ self: super: with self; {
 
   cx-oracle = callPackage ../development/python-modules/cx-oracle { };
 
+  cxx = callPackage ../development/python-modules/cxx { };
+
   cxxfilt = callPackage ../development/python-modules/cxxfilt { };
 
   cxxheaderparser = callPackage ../development/python-modules/cxxheaderparser { };
@@ -14861,8 +14863,6 @@ self: super: with self; {
 
   pycurl = callPackage ../development/python-modules/pycurl { };
 
-  pycxx = callPackage ../development/python-modules/pycxx { };
-
   pycycling = callPackage ../development/python-modules/pycycling { };
 
   pycync = callPackage ../development/python-modules/pycync { };
