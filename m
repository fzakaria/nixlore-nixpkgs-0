From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] curlMinimal: disable gssSupport
Date: Tue, 18 Aug 2026 15:51:33 +0000
Message-ID: <553976.patch.35b38fafa657@nixpkgs.nixlore.dev>
In-Reply-To: <553976@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976/commits/35b38fafa657f0a222f275df669958d1238485f0
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix             |  5 ++-
 pkgs/by-name/cu/curl/package.nix              |  5 +++
 pkgs/by-name/cu/curlMinimal/package.nix       | 35 ++++++++++---------
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix |  3 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 29 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 134896e1fee7..6dd6d646779a 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -112,7 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optionals useSharedLibraries [
       bzip2
-      curlMinimal
+      (curlMinimal.override {
+        # TODO: remove this override on staging
+        gssSupport = true;
+      })
       expat
       libarchive
       xz
diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
index b7fbccd9b1b4..145a2019ce1e 100644
--- a/pkgs/by-name/cu/curl/package.nix
+++ b/pkgs/by-name/cu/curl/package.nix
@@ -3,6 +3,9 @@
   ...
 }@args:
 
+let
+  inherit (curlMinimal) stdenv;
+in
 curlMinimal.override (
   {
     brotliSupport = true;
@@ -10,6 +13,8 @@ curlMinimal.override (
     idnSupport = true;
     pslSupport = true;
     zstdSupport = true;
+
+    gssSupport = !(curlMinimal.override { gssSupport = true; }).meta.broken;
   }
   // removeAttrs args [ "curlMinimal" ]
 )
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 8ef587a7ab88..06d7d0327d6a 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -16,21 +16,7 @@
   gnutls,
   gsaslSupport ? false,
   gsasl,
-  gssSupport ?
-    with stdenv.hostPlatform;
-    (
-      # krb5 is broken on cygwin
-      !(isWindows || isCygwin)
-      &&
-        # disable gss because of: undefined reference to `k5_bcmp'
-        # a very sad story re static: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=439039
-        !isStatic
-      &&
-        # the "mig" tool does not configure its compiler correctly. This could be
-        # fixed in mig, but losing gss support on cross compilation to darwin is
-        # not worth the effort.
-        !(isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform))
-    ),
+  gssSupport ? false,
   libkrb5,
   http2Support ? true,
   nghttp2,
@@ -302,8 +288,23 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     teams = [ lib.teams.security-review ];
     platforms = lib.platforms.all;
-    # Fails to link against static gss
-    broken = stdenv.hostPlatform.isStatic && gssSupport;
+    broken =
+      with stdenv.hostPlatform;
+      gssSupport
+      && (
+        # krb5 is broken on cygwin
+        isWindows
+        || isCygwin
+        ||
+          # broken gss because of: undefined reference to `k5_bcmp'
+          # a very sad story re static: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=439039
+          isStatic
+        ||
+          # the "mig" tool does not configure its compiler correctly. This could be
+          # fixed in mig, but losing gss support on cross compilation to darwin is
+          # not worth the effort.
+          (isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform))
+      );
     pkgConfigModules = [ "libcurl" ];
     mainProgram = "curl";
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "haxx" finalAttrs.version;
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 9e1216cd2ccb..b38eb0f8d97e 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -55,9 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
         singleBinary = false;
       });
 
-      # Avoid messing with libkrb5 and libnghttp2.
+      # Avoid messing with libnghttp2.
       curl_ = curlMinimal.override (prevArgs: {
-        gssSupport = false;
         http2Support = false;
         scpSupport = false;
       });
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9d41e084ad6..1d3fe531d43d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -610,7 +610,7 @@ with pkgs;
             if stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWindows then
               false
             else
-              old.gssSupport or true; # `? true` is the default
+              old.gssSupport or true; # `? false` is the default
           libkrb5 = buildPackages.krb5.override {
             fetchurl = stdenv.fetchurlBoot;
             inherit pkg-config perl openssl;
