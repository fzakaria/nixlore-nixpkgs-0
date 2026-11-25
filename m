From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aardwolf: use finalAttrs
Date: Wed, 25 Nov 2026 13:56:45 +0000
Message-ID: <593079.patch.2bc635df598e@nixpkgs.nixlore.dev>
In-Reply-To: <593079@nixpkgs.nixlore.dev>
References: <593079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593079/commits/2bc635df598e6e413158de264dfe3f1d50148276
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aardwolf/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aardwolf/default.nix b/pkgs/development/python-modules/aardwolf/default.nix
index 1ab694dc7652..29dcf7ac62c0 100644
--- a/pkgs/development/python-modules/aardwolf/default.nix
+++ b/pkgs/development/python-modules/aardwolf/default.nix
@@ -21,7 +21,7 @@
   unicrypto,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aardwolf";
   version = "0.2.13";
   pyproject = true;
@@ -29,20 +29,20 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "skelsec";
     repo = "aardwolf";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8QXPvfVeT3qadxTvt/LQX3XM5tGj6SpfOhP/9xcZHW4=";
   };
 
   patches = [ ./update-pyo3.patch ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
       patches
       ;
-    sourceRoot = "${src.name}/aardwolf/utils/rlers";
+    sourceRoot = "${finalAttrs.src.name}/aardwolf/utils/rlers";
     hash = "sha256-n28jzS2+zbXsdR7rT0PBvcqNacuFMJKUug0mBYc4eFE=";
     patchFlags = [ "-p4" ]; # strip i/aardwolf/utils/rlers/ prefix
   };
@@ -83,8 +83,8 @@ buildPythonPackage rec {
     description = "Asynchronous RDP protocol implementation";
     mainProgram = "ardpscan";
     homepage = "https://github.com/skelsec/aardwolf";
-    changelog = "https://github.com/skelsec/aardwolf/releases/tag/${version}";
+    changelog = "https://github.com/skelsec/aardwolf/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
