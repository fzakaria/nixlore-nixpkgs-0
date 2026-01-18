From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {spandsp,spandsp3}: Don't install generated test data
Date: Sun, 18 Jan 2026 11:16:18 +0000
Message-ID: <481283.patch.0d006ad7fe1b@nixpkgs.nixlore.dev>
In-Reply-To: <481283@nixpkgs.nixlore.dev>
References: <481283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481283/commits/0d006ad7fe1b313515db3ac27728a0e437774c65
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spandsp/common.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index 317e5494f790..1aacb0f1123f 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -45,12 +45,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs autogen.sh
-
-    # pkg-config? What's that?
-    # Actually *check* the value given for --{en,dis}able-tests, not just whether the option was passed
+  ''
+  # pkg-config? What's that?
+  # Actually *check* the value given for --{en,dis}able-tests, not just whether the option was passed
+  + ''
     substituteInPlace configure.ac \
       --replace-fail '$xml2_include_dir /usr/include /usr/local/include /usr/include/libxml2 /usr/local/include/libxml2' '$xml2_include_dir ${lib.getDev libxml2}/include ${lib.getDev libxml2}/include/libxml2 /usr/local/include/libxml2' \
       --replace-fail 'if test -n "$enable_tests" ; then' 'if test "$enable_tests" = "yes" ; then'
+  ''
+  # Don't install generated test data
+  + ''
+    substituteInPlace test-data/{etsi,itu}/fax/Makefile.am \
+      --replace-fail 'nobase_data_DATA' 'noinst_DATA'
   '';
 
   outputs = [
