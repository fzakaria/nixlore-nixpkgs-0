From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecm: set pname and version instead of name
Date: Fri, 23 Jan 2026 10:21:57 +0000
Message-ID: <483014.patch.77ce362a57a0@nixpkgs.nixlore.dev>
In-Reply-To: <483014@nixpkgs.nixlore.dev>
References: <483014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483014/commits/77ce362a57a03f733ce020dc8084c2448e9f2c32
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecm/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ec/ecm/package.nix b/pkgs/by-name/ec/ecm/package.nix
index b3dda039fd12..7b0f55d2dcc9 100644
--- a/pkgs/by-name/ec/ecm/package.nix
+++ b/pkgs/by-name/ec/ecm/package.nix
@@ -6,17 +6,12 @@
   m4,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "ecm";
   version = "7.0.6";
-  name = "${pname}-${version}";
-in
-
-stdenv.mkDerivation {
-  inherit name;
 
   src = fetchurl {
-    url = "https://gitlab.inria.fr/zimmerma/ecm/uploads/ad3e5019fef98819ceae58b78f4cce93/ecm-${version}.tar.gz";
+    url = "https://gitlab.inria.fr/zimmerma/ecm/uploads/ad3e5019fef98819ceae58b78f4cce93/ecm-${finalAttrs.version}.tar.gz";
     hash = "sha256-fSDs5hq2ogrYXywYBkyr133Eapb/iUtSINuxbkZm6KU=";
   };
 
@@ -49,4 +44,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.roconnor ];
     platforms = with lib.platforms; linux ++ darwin;
   };
-}
+})
