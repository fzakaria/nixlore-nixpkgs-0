From: "Arno Vaara" <arnovaara@kirottu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] keycloak: added `vaultType` argument for building with vault support
Date: Sun, 26 Apr 2026 21:02:54 +0000
Message-ID: <513785.patch.9007ebbe497e@nixpkgs.nixlore.dev>
In-Reply-To: <513785@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785/commits/9007ebbe497ef41ce59b6ae90ee86ff5f19fea31
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to be able to use Keycloak vaults like the
file based vault, and the keystore based vault.
---
 pkgs/by-name/ke/keycloak/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 8c97c1191875..7b42a09e5cde 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -11,6 +11,7 @@
   plugins ? [ ],
   extraFeatures ? [ ],
   disabledFeatures ? [ ],
+  vaultType ? null,
 }:
 
 let
@@ -22,6 +23,7 @@ let
       disabledFeatures != [ ]
     ) "--features-disabled=${lib.concatStringsSep "," disabledFeatures}"}
   '';
+  vaultSubcommand = lib.optionalString (vaultType != null) "--vault=${vaultType}";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
@@ -66,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   + ''
     export KC_HOME_DIR=$(pwd)
     export KC_CONF_DIR=$(pwd)/conf
-    bash bin/kc.sh build ${featuresSubcommand}
+    bash bin/kc.sh build ${vaultSubcommand} ${featuresSubcommand}
 
     runHook postBuild
   '';
