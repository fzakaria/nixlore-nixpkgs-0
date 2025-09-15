From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lldap: use finalAttrs when referring to frontend
Date: Mon, 15 Sep 2025 04:58:47 +0000
Message-ID: <443064.patch.bfcaeb207180@nixpkgs.nixlore.dev>
In-Reply-To: <443064@nixpkgs.nixlore.dev>
References: <443064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443064/commits/bfcaeb2071806aa044fb8d9d4c495bb1ad145d8b
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Referring to finalAttrs when setting the assets path
in postInstall makes it easier to override the frontend
without also having to override postInstall.
---
 pkgs/by-name/ll/lldap/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index 2c606a7bd26d..b03c0b314574 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -101,6 +101,7 @@ let
 
 in
 rustPlatform.buildRustPackage (
+  finalAttrs:
   commonDerivationAttrs
   // {
     cargoBuildFlags = [
@@ -115,7 +116,7 @@ rustPlatform.buildRustPackage (
     nativeBuildInputs = [ makeWrapper ];
     postInstall = ''
       wrapProgram $out/bin/lldap \
-        --set LLDAP_ASSETS_PATH ${frontend}
+        --set LLDAP_ASSETS_PATH ${finalAttrs.finalPackage.frontend}
     '';
 
     passthru = {
@@ -138,4 +139,5 @@ rustPlatform.buildRustPackage (
       mainProgram = "lldap";
     };
   }
+
 )
