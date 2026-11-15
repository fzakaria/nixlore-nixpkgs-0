From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netpbm: 11.15.3 -> 11.16.4
Date: Sun, 15 Nov 2026 10:05:25 +0000
Message-ID: <588532.patch.a929e762027a@nixpkgs.nixlore.dev>
In-Reply-To: <588532@nixpkgs.nixlore.dev>
References: <588532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588532/commits/a929e762027aa20f809a14a14c28e56819e30c4d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netpbm/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netpbm/package.nix b/pkgs/by-name/ne/netpbm/package.nix
index abe9e3a07801..29fadb554a59 100644
--- a/pkgs/by-name/ne/netpbm/package.nix
+++ b/pkgs/by-name/ne/netpbm/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Determine version and revision from:
   # https://sourceforge.net/p/netpbm/code/HEAD/log/?path=/advanced
   pname = "netpbm";
-  version = "11.15.3";
+  version = "11.16.4";
 
   outputs = [
     "bin"
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/netpbm/code/advanced";
-    rev = "5264";
-    hash = "sha256-5G2OitW25ZNsdBcVkKfLpFJWjTm9VcB3ca0QllOSugI=";
+    rev = "5468";
+    hash = "sha256-1tqKiUgz5w1t1/Cwsl97LktZ1bYWuTR9Rnbad6mBSeM=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Install libnetpbm.so symlink to correct destination
     substituteInPlace lib/Makefile \
       --replace-fail '/sharedlink' '/lib'
+    # Remove vendored libjbig
+    rm -r converter/other/jbig/libjbig
   '';
 
   configurePhase = ''
