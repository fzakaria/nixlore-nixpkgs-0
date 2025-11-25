From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] treewide: replace skalibs.lib -> lib.getLib skalibs
Date: Tue, 25 Nov 2025 21:24:23 +0000
Message-ID: <465064.patch.25367db03c63@nixpkgs.nixlore.dev>
In-Reply-To: <465064@nixpkgs.nixlore.dev>
References: <465064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465064/commits/25367db03c635571af41f3eab4f48ccf8ae56b0e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdtools/package.nix           |  2 +-
 .../skaware-packages/execline/default.nix     |  8 +++----
 .../skaware-packages/mdevd/default.nix        |  4 ++--
 .../skaware-packages/nsss/default.nix         | 21 +++++++++++++++----
 .../skaware-packages/s6-dns/default.nix       | 12 +++++++----
 .../s6-linux-init/default.nix                 |  6 +++---
 .../s6-linux-utils/default.nix                |  6 +++---
 .../s6-networking/default.nix                 |  6 +++---
 .../s6-portable-utils/default.nix             |  6 +++---
 .../skaware-packages/s6-rc/default.nix        |  6 +++---
 .../skaware-packages/s6/default.nix           |  6 +++---
 .../sdnotify-wrapper/default.nix              |  2 +-
 .../skaware-packages/tipidee/default.nix      |  7 ++++---
 .../skaware-packages/utmps/default.nix        | 12 +++++++----
 14 files changed, 63 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/fd/fdtools/package.nix b/pkgs/by-name/fd/fdtools/package.nix
index e7cfff46f620..fc812471c2a4 100644
--- a/pkgs/by-name/fd/fdtools/package.nix
+++ b/pkgs/by-name/fd/fdtools/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
       conf-compile/defaults/host_compile.sh \
       > conf-compile/host_compile.sh
 
-    echo "${skalibs.lib}/lib/skalibs/sysdeps" \
+    echo "${lib.getLib skalibs}/lib/skalibs/sysdeps" \
       > conf-compile/depend_skalibs_sysdeps
   '';
 
diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index 0f7ae2d61e09..0abccac210cc 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -44,10 +44,10 @@ skawarePackages.buildPackage {
     "--dynlibdir=\${lib}/lib"
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
   ];
 
   postInstall = ''
@@ -71,7 +71,7 @@ skawarePackages.buildPackage {
       -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
       -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
       -I "${skalibs.dev}/include" \
-      -L "${skalibs.lib}/lib" \
+      -L "${lib.getLib skalibs}/lib" \
       -o "$bin/bin/execlineb" \
       ${./execlineb-wrapper.c} \
       -lskarnet
diff --git a/pkgs/development/skaware-packages/mdevd/default.nix b/pkgs/development/skaware-packages/mdevd/default.nix
index 6dca12f32222..06d68f938b13 100644
--- a/pkgs/development/skaware-packages/mdevd/default.nix
+++ b/pkgs/development/skaware-packages/mdevd/default.nix
@@ -20,9 +20,9 @@ skawarePackages.buildPackage {
   ];
 
   configureFlags = [
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/skaware-packages/nsss/default.nix b/pkgs/development/skaware-packages/nsss/default.nix
index b2148a1c3a25..51730924c016 100644
--- a/pkgs/development/skaware-packages/nsss/default.nix
+++ b/pkgs/development/skaware-packages/nsss/default.nix
@@ -1,4 +1,8 @@
-{ skawarePackages, skalibs }:
+{
+  lib,
+  skawarePackages,
+  skalibs,
+}:
 
 skawarePackages.buildPackage {
   pname = "nsss";
@@ -7,16 +11,25 @@ skawarePackages.buildPackage {
 
   description = "Implementation of a subset of the pwd.h, group.h and shadow.h family of functions";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    skalibs
+  ];
+
   # TODO: nsss support
   configureFlags = [
     "--libdir=\${lib}/lib"
     "--dynlibdir=\${lib}/lib"
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
+    "--with-pkgconfig"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/skaware-packages/s6-dns/default.nix b/pkgs/development/skaware-packages/s6-dns/default.nix
index 0ba1dc87cf8d..0ae61e66c7e6 100644
--- a/pkgs/development/skaware-packages/s6-dns/default.nix
+++ b/pkgs/development/skaware-packages/s6-dns/default.nix
@@ -1,4 +1,8 @@
-{ skawarePackages, skalibs }:
+{
+  lib,
+  skawarePackages,
+  skalibs,
+}:
 
 skawarePackages.buildPackage {
   pname = "s6-dns";
@@ -21,10 +25,10 @@ skawarePackages.buildPackage {
     "--dynlibdir=\${lib}/lib"
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/skaware-packages/s6-linux-init/default.nix b/pkgs/development/skaware-packages/s6-linux-init/default.nix
index 5c33097e39cd..fa1b1414ba70 100644
--- a/pkgs/development/skaware-packages/s6-linux-init/default.nix
+++ b/pkgs/development/skaware-packages/s6-linux-init/default.nix
@@ -26,14 +26,14 @@ skawarePackages.buildPackage {
   configureFlags = [
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
     "--with-include=${execline.dev}/include"
     "--with-include=${s6.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
     "--with-lib=${s6.out}/lib"
     "--with-lib=${execline.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
     "--with-dynlib=${execline.lib}/lib"
     "--with-dynlib=${s6.out}/lib"
   ];
diff --git a/pkgs/development/skaware-packages/s6-linux-utils/default.nix b/pkgs/development/skaware-packages/s6-linux-utils/default.nix
index 4bed5e28fbaf..ec27ece92490 100644
--- a/pkgs/development/skaware-packages/s6-linux-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-linux-utils/default.nix
@@ -23,10 +23,10 @@ skawarePackages.buildPackage {
   configureFlags = [
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/skaware-packages/s6-networking/default.nix b/pkgs/development/skaware-packages/s6-networking/default.nix
index 2c5493ec7b21..4d7b154a6e99 100644
--- a/pkgs/development/skaware-packages/s6-networking/default.nix
+++ b/pkgs/development/skaware-packages/s6-networking/default.nix
@@ -53,16 +53,16 @@ skawarePackages.buildPackage {
     "--dynlibdir=\${lib}/lib"
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
     "--with-include=${execline.dev}/include"
     "--with-include=${s6.dev}/include"
     "--with-include=${s6-dns.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
     "--with-lib=${execline.lib}/lib"
     "--with-lib=${s6.out}/lib"
     "--with-lib=${s6-dns.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
     "--with-dynlib=${execline.lib}/lib"
     "--with-dynlib=${s6.out}/lib"
     "--with-dynlib=${s6-dns.lib}/lib"
diff --git a/pkgs/development/skaware-packages/s6-portable-utils/default.nix b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
index d19cec4b1e73..4109a4241c89 100644
--- a/pkgs/development/skaware-packages/s6-portable-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
@@ -29,10 +29,10 @@ skawarePackages.buildPackage {
   configureFlags = [
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index 658f1111b305..e68b020d324c 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -38,14 +38,14 @@ skawarePackages.buildPackage {
     "--dynlibdir=\${lib}/lib"
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
     "--with-include=${execline.dev}/include"
     "--with-include=${s6.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
     "--with-lib=${execline.lib}/lib"
     "--with-lib=${s6.out}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
     "--with-dynlib=${execline.lib}/lib"
     "--with-dynlib=${s6.out}/lib"
   ];
diff --git a/pkgs/development/skaware-packages/s6/default.nix b/pkgs/development/skaware-packages/s6/default.nix
index 6c69c09c1537..47bd9c12df88 100644
--- a/pkgs/development/skaware-packages/s6/default.nix
+++ b/pkgs/development/skaware-packages/s6/default.nix
@@ -37,12 +37,12 @@ skawarePackages.buildPackage {
     "--dynlibdir=\${out}/lib"
     "--bindir=\${out}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
     "--with-include=${execline.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
     "--with-lib=${execline.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
     "--with-dynlib=${execline.lib}/lib"
   ];
 
diff --git a/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix b/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix
index d9fa940a3294..090931392ac6 100644
--- a/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix
+++ b/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix
@@ -37,7 +37,7 @@ runCommandCC "sdnotify-wrapper"
     $CC \
       -o $bin/bin/sdnotify-wrapper \
       -I${skalibs.dev}/include \
-      -L${skalibs.lib}/lib \
+      -L${lib.getLib skalibs}/lib \
       ${src} \
       -lskarnet
 
diff --git a/pkgs/development/skaware-packages/tipidee/default.nix b/pkgs/development/skaware-packages/tipidee/default.nix
index 2505aaf4b94d..a2953f3b4038 100644
--- a/pkgs/development/skaware-packages/tipidee/default.nix
+++ b/pkgs/development/skaware-packages/tipidee/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   skawarePackages,
   stdenv,
   skalibs,
@@ -25,10 +26,10 @@ skawarePackages.buildPackage {
     "--dynlibdir=\${lib}/lib"
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
 
     # we set sysconfdir to /etc here to allow tipidee-config
     # to look in the global paths for its configs.
diff --git a/pkgs/development/skaware-packages/utmps/default.nix b/pkgs/development/skaware-packages/utmps/default.nix
index bb07bb538409..dd62eb25ce32 100644
--- a/pkgs/development/skaware-packages/utmps/default.nix
+++ b/pkgs/development/skaware-packages/utmps/default.nix
@@ -1,4 +1,8 @@
-{ skawarePackages, skalibs }:
+{
+  lib,
+  skawarePackages,
+  skalibs,
+}:
 
 skawarePackages.buildPackage {
   pname = "utmps";
@@ -12,10 +16,10 @@ skawarePackages.buildPackage {
     "--dynlibdir=\${lib}/lib"
     "--bindir=\${bin}/bin"
     "--includedir=\${dev}/include"
-    "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
+    "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
-    "--with-lib=${skalibs.lib}/lib"
-    "--with-dynlib=${skalibs.lib}/lib"
+    "--with-lib=${lib.getLib skalibs}/lib"
+    "--with-dynlib=${lib.getLib skalibs}/lib"
   ];
 
   postInstall = ''
