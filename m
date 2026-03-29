From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cdb: 0.75 -> 20251021
Date: Sun, 29 Mar 2026 19:02:07 +0000
Message-ID: <504781.patch.0850fe595b33@nixpkgs.nixlore.dev>
In-Reply-To: <504781@nixpkgs.nixlore.dev>
References: <504781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504781/commits/0850fe595b33adeace2f514aefa2294da18239de
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdb/disable-chmod-dirs.patch | 22 ++++++
 pkgs/by-name/cd/cdb/package.nix              | 72 ++++++++------------
 2 files changed, 50 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/cd/cdb/disable-chmod-dirs.patch

diff --git a/pkgs/by-name/cd/cdb/disable-chmod-dirs.patch b/pkgs/by-name/cd/cdb/disable-chmod-dirs.patch
new file mode 100644
index 000000000000..64eefa873b57
--- /dev/null
+++ b/pkgs/by-name/cd/cdb/disable-chmod-dirs.patch
@@ -0,0 +1,22 @@
+diff --git a/instcopy.c b/instcopy.c
+index 5e3b245..a1270ce 100644
+--- a/instcopy.c
++++ b/instcopy.c
+@@ -31,8 +31,6 @@ void hier_h(const char *home,num mode)
+   if (mkdir(home,0700) == -1)
+     if (errno != EEXIST)
+       strerr_die4sys(111,FATAL,"unable to mkdir ",home,": ");
+-  if (chmod(home,mode) == -1)
+-    strerr_die4sys(111,FATAL,"unable to chmod ",home,": ");
+ }
+ 
+ void hier_d(const char *home,const char *subdir,num mode)
+@@ -42,8 +40,6 @@ void hier_d(const char *home,const char *subdir,num mode)
+   if (mkdir(subdir,0700) == -1)
+     if (errno != EEXIST)
+       strerr_die6sys(111,FATAL,"unable to mkdir ",home,"/",subdir,": ");
+-  if (chmod(subdir,mode) == -1)
+-    strerr_die6sys(111,FATAL,"unable to chmod ",home,"/",subdir,": ");
+ }
+ 
+ static char inbuf_space[INBUF_SIZE];
diff --git a/pkgs/by-name/cd/cdb/package.nix b/pkgs/by-name/cd/cdb/package.nix
index c92961ef09e5..43795b8801cb 100644
--- a/pkgs/by-name/cd/cdb/package.nix
+++ b/pkgs/by-name/cd/cdb/package.nix
@@ -2,72 +2,56 @@
   stdenv,
   lib,
   fetchurl,
-  fetchFromGitHub,
 }:
 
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
+stdenv.mkDerivation (finalAttrs: {
   pname = "cdb";
-  inherit version;
+  version = "20251021";
 
   src = fetchurl {
-    url = "https://cr.yp.to/cdb/cdb-${version}.tar.gz";
-    inherit sha256;
+    url = "https://cdb.cr.yp.to/cdb-${finalAttrs.version}.tar.gz";
+    hash = "sha256-jlMdY5C818mky9Fv7TYybu546LDlwHg6gVimp5Q3490=";
   };
 
   outputs = [
-    "bin"
-    "doc"
     "out"
+    "doc"
+    "man"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=implicit-int"
-    "-Wno-error=implicit-function-declaration"
+  patches = [
+    # disable chmod on output directories
+    ./disable-chmod-dirs.patch
   ];
 
   postPatch = ''
-    # A little patch, borrowed from Archlinux AUR, borrowed from Gentoo Portage
-    sed -e 's/^extern int errno;$/#include <errno.h>/' -i error.h
+    # Don't hardcode gcc
+    substituteInPlace conf-cc conf-ld --replace-fail 'gcc' '${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc'
   '';
 
-  postInstall = ''
-    # don't use make setup, but move the binaries ourselves
-    mkdir -p $bin/bin
-    install -m 755 -t $bin/bin/ cdbdump cdbget cdbmake cdbmake-12 cdbmake-sv cdbstats cdbtest
+  configurePhase = ''
+    runHook preConfigure
 
-    # patch paths in scripts
-    function cdbmake-subst {
-      substituteInPlace $bin/bin/$1 \
-        --replace /usr/local/bin/cdbmake $bin/bin/cdbmake
-    }
-    cdbmake-subst cdbmake-12
-    cdbmake-subst cdbmake-sv
+    # Set install prefix to output directory
+    echo "$out" > conf-home
+
+    runHook postConfigure
+  '';
+
+  postInstall = ''
+    mkdir -p $man/share/man/man1 $man/share/man/man3
+    cp doc/man/*.1 $man/share/man/man1/
+    cp doc/man/*.3 $man/share/man/man3/
 
-    # docs
-    mkdir -p $doc/share/cdb
-    cp -r "${docRepo}/docs" $doc/share/cdb/html
+    mkdir -p $doc/share/doc/cdb
+    cp doc/*.md $doc/share/doc/cdb/
+    cp -r doc/html $doc/share/doc/cdb/
   '';
 
   meta = {
-    homepage = "https://cr.yp.to/cdb.html";
+    homepage = "https://cdb.cr.yp.to/";
     license = lib.licenses.publicDomain;
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
