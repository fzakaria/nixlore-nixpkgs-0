From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf4: enable szip support with libaec
Date: Sat, 07 Nov 2026 20:31:14 +0000
Message-ID: <584677.patch.d8189128adb2@nixpkgs.nixlore.dev>
In-Reply-To: <584677@nixpkgs.nixlore.dev>
References: <584677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584677/commits/d8189128adb2e9cfe7f1811004cc2caf0183e7e3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf4/package.nix                          | 8 ++++----
 pkgs/development/interpreters/gnudatalanguage/default.nix | 7 +++----
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hd/hdf4/package.nix b/pkgs/by-name/hd/hdf4/package.nix
index 045a5b5092db..92a8383a1d5e 100644
--- a/pkgs/by-name/hd/hdf4/package.nix
+++ b/pkgs/by-name/hd/hdf4/package.nix
@@ -8,8 +8,8 @@
   uselibtirpc ? stdenv.hostPlatform.isLinux,
   libtirpc,
   zlib,
-  szipSupport ? false,
-  szip,
+  szipSupport ? true,
+  libaec,
   javaSupport ? false,
   jdk,
   fortranSupport ? false,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optional javaSupport jdk
-  ++ lib.optional szipSupport szip
+  ++ lib.optional szipSupport libaec
   ++ lib.optional uselibtirpc libtirpc;
 
   cmakeFlags = [
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
       uselibtirpc
       libtirpc
       szipSupport
-      szip
+      libaec
       javaSupport
       jdk
       ;
diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
index d16c97bad0ae..caa7c1882dc5 100644
--- a/pkgs/development/interpreters/gnudatalanguage/default.nix
+++ b/pkgs/development/interpreters/gnudatalanguage/default.nix
@@ -40,7 +40,6 @@
   mpi,
   # Unfree optional dependency for hdf4 and hdf5
   enableSzip ? false,
-  szip,
   libaec,
   enableHDF4 ? true,
   hdf4,
@@ -74,7 +73,7 @@ let
       hdf4.override {
         uselibtirpc = enableLibtirpc;
         szipSupport = enableSzip;
-        inherit szip;
+        inherit libaec;
       };
   hdf5-custom =
     if hdf5-forced != null then
@@ -176,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enableWX wxwidgets_3_2
   ++ lib.optional enableMPI mpi
   ++ lib.optional enableLibtirpc hdf4-custom.libtirpc
-  ++ lib.optional enableSzip szip;
+  ++ lib.optional enableSzip libaec;
 
   propagatedBuildInputs = [
     (python3.withPackages (ps: with ps; [ numpy ]))
@@ -190,7 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (!enableGRIB) "-DGRIB=OFF"
     ++ lib.optional (!enableGLPK) "-DGLPK=OFF"
     ++ lib.optional (!enableWX) "-DWXWIDGETS=OFF"
-    ++ lib.optional enableSzip "-DSZIPDIR=${szip}"
+    ++ lib.optional enableSzip "-DSZIPDIR=${libaec}"
     ++ lib.optionals enableXWin [
       "-DX11=ON"
       "-DX11DIR=${plplot-with-drivers.libx11}"
