From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cdb: migrate to by-name
Date: Sun, 29 Mar 2026 19:02:06 +0000
Message-ID: <504781.patch.15c8ea3b6e93@nixpkgs.nixlore.dev>
In-Reply-To: <504781@nixpkgs.nixlore.dev>
References: <504781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504781/commits/15c8ea3b6e936cbda0487649e628e371f0a235f6
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdb/package.nix               | 73 +++++++++++++++++++
 .../tools/database/cdb/default.nix            | 73 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 73 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/cd/cdb/package.nix
 delete mode 100644 pkgs/development/tools/database/cdb/default.nix

diff --git a/pkgs/by-name/cd/cdb/package.nix b/pkgs/by-name/cd/cdb/package.nix
new file mode 100644
index 000000000000..c92961ef09e5
--- /dev/null
+++ b/pkgs/by-name/cd/cdb/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchFromGitHub,
+}:
+
+let
+  version = "0.75";
+  sha256 = "1iajg55n47hqxcpdzmyq4g4aprx7bzxcp885i850h355k5vmf68r";
+  # Please don’t forget to update the docs:
+  # clone https://github.com/Profpatsch/cdb-docs
+  # and create a pull request with the result of running
+  # ./update <version>
+  # from the repository’s root folder.
+  docRepo = fetchFromGitHub {
+    owner = "Profpatsch";
+    repo = "cdb-docs";
+    rev = "359b6c55c9e170ebfc88f3f38face8ae2315eacb";
+    sha256 = "1y0ivviy58i0pmavhvrpznc4yjigjknff298gnw9rkg5wxm0gbbq";
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "cdb";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://cr.yp.to/cdb/cdb-${version}.tar.gz";
+    inherit sha256;
+  };
+
+  outputs = [
+    "bin"
+    "doc"
+    "out"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-int"
+    "-Wno-error=implicit-function-declaration"
+  ];
+
+  postPatch = ''
+    # A little patch, borrowed from Archlinux AUR, borrowed from Gentoo Portage
+    sed -e 's/^extern int errno;$/#include <errno.h>/' -i error.h
+  '';
+
+  postInstall = ''
+    # don't use make setup, but move the binaries ourselves
+    mkdir -p $bin/bin
+    install -m 755 -t $bin/bin/ cdbdump cdbget cdbmake cdbmake-12 cdbmake-sv cdbstats cdbtest
+
+    # patch paths in scripts
+    function cdbmake-subst {
+      substituteInPlace $bin/bin/$1 \
+        --replace /usr/local/bin/cdbmake $bin/bin/cdbmake
+    }
+    cdbmake-subst cdbmake-12
+    cdbmake-subst cdbmake-sv
+
+    # docs
+    mkdir -p $doc/share/cdb
+    cp -r "${docRepo}/docs" $doc/share/cdb/html
+  '';
+
+  meta = {
+    homepage = "https://cr.yp.to/cdb.html";
+    license = lib.licenses.publicDomain;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/database/cdb/default.nix b/pkgs/development/tools/database/cdb/default.nix
deleted file mode 100644
index c92961ef09e5..000000000000
--- a/pkgs/development/tools/database/cdb/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchFromGitHub,
-}:
-
-let
-  version = "0.75";
-  sha256 = "1iajg55n47hqxcpdzmyq4g4aprx7bzxcp885i850h355k5vmf68r";
-  # Please don’t forget to update the docs:
-  # clone https://github.com/Profpatsch/cdb-docs
-  # and create a pull request with the result of running
-  # ./update <version>
-  # from the repository’s root folder.
-  docRepo = fetchFromGitHub {
-    owner = "Profpatsch";
-    repo = "cdb-docs";
-    rev = "359b6c55c9e170ebfc88f3f38face8ae2315eacb";
-    sha256 = "1y0ivviy58i0pmavhvrpznc4yjigjknff298gnw9rkg5wxm0gbbq";
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "cdb";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://cr.yp.to/cdb/cdb-${version}.tar.gz";
-    inherit sha256;
-  };
-
-  outputs = [
-    "bin"
-    "doc"
-    "out"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=implicit-int"
-    "-Wno-error=implicit-function-declaration"
-  ];
-
-  postPatch = ''
-    # A little patch, borrowed from Archlinux AUR, borrowed from Gentoo Portage
-    sed -e 's/^extern int errno;$/#include <errno.h>/' -i error.h
-  '';
-
-  postInstall = ''
-    # don't use make setup, but move the binaries ourselves
-    mkdir -p $bin/bin
-    install -m 755 -t $bin/bin/ cdbdump cdbget cdbmake cdbmake-12 cdbmake-sv cdbstats cdbtest
-
-    # patch paths in scripts
-    function cdbmake-subst {
-      substituteInPlace $bin/bin/$1 \
-        --replace /usr/local/bin/cdbmake $bin/bin/cdbmake
-    }
-    cdbmake-subst cdbmake-12
-    cdbmake-subst cdbmake-sv
-
-    # docs
-    mkdir -p $doc/share/cdb
-    cp -r "${docRepo}/docs" $doc/share/cdb/html
-  '';
-
-  meta = {
-    homepage = "https://cr.yp.to/cdb.html";
-    license = lib.licenses.publicDomain;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c6306892b86..98b73c5c90b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3787,10 +3787,6 @@ with pkgs;
     egg2nix
     ;
 
-  cdb = callPackage ../development/tools/database/cdb {
-    stdenv = gccStdenv;
-  };
-
   libclang = llvmPackages.libclang;
   clang-manpages = llvmPackages.clang-manpages;
 
