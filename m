From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/knot-resolver: use remarshal v2
Date: Wed, 29 Jul 2026 21:29:45 +0000
Message-ID: <547212.patch.74dc5556d14b@nixpkgs.nixlore.dev>
In-Reply-To: <547212@nixpkgs.nixlore.dev>
References: <547212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547212/commits/74dc5556d14b67164f2f1f8e406317515eecb3a5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot-resolver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
index d943b29b5b73..4aa8d47f110a 100644
--- a/nixos/modules/services/networking/knot-resolver.nix
+++ b/nixos/modules/services/networking/knot-resolver.nix
@@ -10,17 +10,17 @@ let
   configFile = pkgs.callPackage (
     {
       runCommandLocal,
-      remarshal_0_17,
+      remarshal,
       stdenv,
     }:
     runCommandLocal "knot-resolver.yaml"
       {
-        nativeBuildInputs = [ remarshal_0_17 ];
+        nativeBuildInputs = [ remarshal ];
         value = builtins.toJSON cfg.settings;
         passAsFile = [ "value" ];
       }
       ''
-        json2yaml "$valuePath" "$out"
+        remarshal --from json --to yaml-1.1 "$valuePath" "$out"
         ${
           # We skip validation if the build platform cannot execute # the binary targeting the host platform.
           lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
