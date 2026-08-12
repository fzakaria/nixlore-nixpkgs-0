From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystfel: 0.12.0 -> 0.13.0
Date: Wed, 12 Aug 2026 06:39:44 +0000
Message-ID: <551759.patch.1a09d78b393d@nixpkgs.nixlore.dev>
In-Reply-To: <551759@nixpkgs.nixlore.dev>
References: <551759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551759/commits/1a09d78b393da553ef76dcbfbf0c473e63b66993
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../link-to-argp-standalone-if-needed.patch   | 22 -------------------
 pkgs/by-name/cr/crystfel/package.nix          | 22 +++++++------------
 2 files changed, 8 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch

diff --git a/pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch b/pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch
deleted file mode 100644
index 7c3b2b330dd9..000000000000
--- a/pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/meson.build b/meson.build
-index e9bea380..53e4373e 100644
---- a/meson.build
-+++ b/meson.build
-@@ -206,10 +206,16 @@ if asapodep.found()
-   indexamajig_sources += ['src/im-asapo.c']
- endif
- 
-+if build_machine.system() == 'darwin' or build_machine.system() == 'freebsd' or not cc.links('#include <argp.h>\nstatic error_t parse_opt (int key, char *arg, struct argp_state *state) { argp_usage(state); return 0; }; void main() {}')
-+    argpdep = cc.find_library('argp')
-+else
-+    argpdep = dependency('', required : false)
-+endif
-+
- indexamajig = executable('indexamajig', indexamajig_sources,
-                          dependencies: [mdep, rtdep, libcrystfeldep, gsldep,
-                                         pthreaddep, zmqdep, asapodep, asapoproddep,
--                                        fftwdep, cjsondep],
-+                                        fftwdep, cjsondep, argpdep],
-                          install: true,
-                          install_rpath: crystfel_rpath)
- 
diff --git a/pkgs/by-name/cr/crystfel/package.nix b/pkgs/by-name/cr/crystfel/package.nix
index 1b5fdbd9d8b6..d6581ae4b8cb 100644
--- a/pkgs/by-name/cr/crystfel/package.nix
+++ b/pkgs/by-name/cr/crystfel/package.nix
@@ -122,10 +122,10 @@ let
 
   xgandalf = stdenv.mkDerivation rec {
     pname = "xgandalf";
-    version = "c6c5003ff1086e8c0fb5313660b4f02f3a3aab7b";
+    version = "8a63600ec778b155031adc3c151424aaced6a0cc";
     src = fetchurl {
       url = "https://gitlab.desy.de/thomas.white/xgandalf/-/archive/${version}/xgandalf-${version}.tar.gz";
-      hash = "sha256-/uZlBwAINSoYqgLQFTMz8rS1Rpadu79JkO6Bu/+Nx9E=";
+      hash = "sha256-UhFbpv+4qMwxEQIJpVpMzSg46P0vm0dkEyJDzxVu6XY=";
     };
 
     nativeBuildInputs = [
@@ -138,10 +138,10 @@ let
 
   pinkIndexer = stdenv.mkDerivation rec {
     pname = "pinkindexer";
-    version = "15caa21191e27e989b750b29566e4379bc5cd21a";
+    version = "85f3883f8c1fe98a03e5f3d371f2da4fee97894e";
     src = fetchurl {
       url = "https://gitlab.desy.de/thomas.white/pinkindexer/-/archive/${version}/pinkindexer-${version}.tar.gz";
-      hash = "sha256-v/SCJiHAV05Lc905y/dE8uBXlW+lLX9wau4XORYdbQg=";
+      hash = "sha256-W4COYdeESP0S2KhB2UdaJSbxNiFm5yyapKkmICDtP0A=";
     };
 
     nativeBuildInputs = [
@@ -154,10 +154,10 @@ let
 
   fdip = stdenv.mkDerivation rec {
     pname = "fdip";
-    version = "5628fedddd79323b4b26df9b85e9543d83286d4c";
+    version = "631792e90ed2c3e226dce77bf97917305293ac66";
     src = fetchurl {
       url = "https://gitlab.desy.de/thomas.white/fdip/-/archive/${version}/fdip-${version}.tar.gz";
-      hash = "sha256-EaihnW7p//ecgMn+KKlfmBeXrnAqs+HdhN+ovuSrtiQ=";
+      hash = "sha256-nnvOPl35NgtJ13fgWWAuVhtWT/JOk2DyYmBgI0ojZ2o=";
     };
 
     nativeBuildInputs = [
@@ -221,10 +221,10 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "crystfel";
-  version = "0.12.0";
+  version = "0.13.0";
   src = fetchurl {
     url = "https://www.desy.de/~twhite/crystfel/crystfel-${version}.tar.gz";
-    sha256 = "sha256-H/caXhsIdgsiat3UTi1QMF9J22dtyEB6YEIn9f8wWB4=";
+    sha256 = "sha256-6Fz7W8kRKlaTmnL+21t20UgkTjr3oC08IOzAGOseaQU=";
   };
   nativeBuildInputs = [
     meson
@@ -261,12 +261,6 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals withBitshuffle [ hdf5-external-filter-plugins ];
 
-  patches = [
-    # on darwin at least, we need to link to a separate argp library;
-    # this patch adds a test for this and the necessary linker options
-    ./link-to-argp-standalone-if-needed.patch
-  ];
-
   # CrystFEL calls mosflm by searching PATH for it. We could've create a wrapper script that sets the PATH, but
   # we'd have to do that for every CrystFEL executable (indexamajig, crystfel, partialator). Better to just
   # hard-code mosflm's path once.
