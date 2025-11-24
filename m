From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.logs: switch back to SRI hash
Date: Mon, 24 Nov 2025 21:55:35 +0000
Message-ID: <464710.patch.6d5bc274d44f@nixpkgs.nixlore.dev>
In-Reply-To: <464710@nixpkgs.nixlore.dev>
References: <464710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464710/commits/6d5bc274d44f2e21de2f0d040aea7648f005522e
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/logs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
index 0f80db5c04e0..7ae7e5448537 100644
--- a/pkgs/development/ocaml-modules/logs/default.nix
+++ b/pkgs/development/ocaml-modules/logs/default.nix
@@ -20,11 +20,11 @@ let
     {
       "0.8.0" = {
         minimalOCamlVersion = "4.03";
-        sha512 = "c34c67b00d6a989a2660204ea70db8521736d6105f15d1ee0ec6287a662798fe5c4d47075c6e7c84f5d5372adb5af5c4c404f79db70d69140af5e0ebbea3b6a5";
+        hash = "sha256-mmFRQJX6QvMBIzJiO2yNYF1Ce+qQS2oNF3+OwziCNtg=";
       };
       "0.10.0" = {
         minimalOCamlVersion = "4.14";
-        sha512 = "122b7a77bd07aee1e0cb8e07e82b195a12528cf015e72fa0dd5afaae26ce04bad9b29f32a6d3bd3547fe522b8a036608785e8adb900e31580a0d555719bbb7e7";
+        hash = "sha256-dg7CkcEo11t0gmCRM3dk+SW1ykFLAuLTNqCze/MN9Oo=";
       };
     }
     .${version};
@@ -66,7 +66,7 @@ buildTopkgPackage {
 
   src = fetchurl {
     url = "${webpage}/releases/${pname}-${version}.tbz";
-    inherit (param) sha512;
+    inherit (param) hash;
   };
 
   buildInputs = optional_buildInputs;
