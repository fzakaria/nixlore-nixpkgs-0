From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: Make inputDerivation name more distinct from original
Date: Fri, 21 Nov 2025 23:49:05 +0000
Message-ID: <463882.patch.6f19999e3efe@nixpkgs.nixlore.dev>
In-Reply-To: <463882@nixpkgs.nixlore.dev>
References: <463882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463882/commits/6f19999e3efe39336f652e2f2ca2388450c04273
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it can be very confusing, because you have one "hello"
derivation which actually builds hello, while the other doesn't
---
 pkgs/stdenv/generic/make-derivation.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index d01e48f732ed..673a2676a19f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -878,8 +878,7 @@ let
         inputDerivation = derivation (
           deleteFixedOutputRelatedAttrs derivationArg
           // {
-            # Add a name in case the original drv didn't have one
-            name = derivationArg.name or "inputDerivation";
+            name = "inputDerivation${lib.optionalString (derivationArg ? name) "-${derivationArg.name}"}";
             # This always only has one output
             outputs = [ "out" ];
 
