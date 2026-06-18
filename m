From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecdsautils: adopt and modernize
Date: Thu, 18 Jun 2026 17:37:23 +0000
Message-ID: <533040.patch.4ffeb5ca5093@nixpkgs.nixlore.dev>
In-Reply-To: <533040@nixpkgs.nixlore.dev>
References: <533040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533040/commits/4ffeb5ca50937d635f935ccc2f624e6e564f9837
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecdsautils/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/ecdsautils/package.nix b/pkgs/by-name/ec/ecdsautils/package.nix
index 58c1056bcf59..c57be5fc6fa5 100644
--- a/pkgs/by-name/ec/ecdsautils/package.nix
+++ b/pkgs/by-name/ec/ecdsautils/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   doxygen,
   libuecc,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ libuecc ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description = "Tiny collection of programs used for ECDSA (keygen, sign, verify)";
     homepage = "https://github.com/freifunk-gluon/ecdsautils/";
@@ -41,7 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       bsd2
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ aiyion ];
+    mainProgram = "ecdsautil";
     platforms = lib.platforms.unix;
   };
 })
