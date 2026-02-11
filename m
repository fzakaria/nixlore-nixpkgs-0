From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldmud: fix build, remove Python310
Date: Wed, 11 Feb 2026 14:25:31 +0000
Message-ID: <489427.patch.1f45aafbae0e@nixpkgs.nixlore.dev>
In-Reply-To: <489427@nixpkgs.nixlore.dev>
References: <489427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489427/commits/1f45aafbae0e2b7d23745e7a15466fb6f97e17c0
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldmud/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
index 18c778ff1340..e93f77462a5d 100644
--- a/pkgs/by-name/ld/ldmud/package.nix
+++ b/pkgs/by-name/ld/ldmud/package.nix
@@ -23,7 +23,7 @@
   tlsSupport ? false,
   openssl,
   pythonSupport ? false,
-  python310,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional postgresSupport libpq
   ++ lib.optional sqliteSupport sqlite
   ++ lib.optional tlsSupport openssl
-  ++ lib.optional pythonSupport python310
+  ++ lib.optional pythonSupport python3
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   # To support systems without autoconf LD puts its configure.ac in a non-default
@@ -94,6 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
       export LDFLAGS="$LDFLAGS -L${libiconv}/lib -liconv"
     '';
 
+  env.NIX_CFLAGS_COMPILE =
+    # Required for legacy C code in source
+    "-std=gnu99";
+
   installTargets = [
     "install-driver"
     "install-utils"
