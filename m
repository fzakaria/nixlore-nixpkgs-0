From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] nixos/anubis: add missing botPolicy option implementation
Date: Thu, 11 Sep 2025 17:07:49 +0000
Message-ID: <442100.patch.15b145f9b1b6@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/15b145f9b1b6b91ccd43a5def7989f8b5c2f25a5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/anubis.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index d44619446b7c..968595d303d1 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -55,7 +55,7 @@ let
           type = types.str;
         };
 
-        botPolicy = lib.mkOption {
+        botPolicy = mkDefaultOption "botPolicy" {
           default = null;
           description = ''
             Anubis policy configuration in Nix syntax. Set to `null` to use the baked-in policy which should be
@@ -265,7 +265,18 @@ in
         wants = [ "network-online.target" ];
 
         environment = lib.mapAttrs (lib.const (lib.generators.mkValueStringDefault { })) (
-          lib.filterAttrs (_: v: v != null) instance.settings
+          lib.filterAttrs (_: v: v != null) (
+            instance.settings
+            // {
+              POLICY_FNAME =
+                if instance.settings.POLICY_FNAME != null then
+                  instance.settings.POLICY_FNAME
+                else if instance.botPolicy != null then
+                  jsonFormat.generate "${instanceName name}-botPolicy.json" instance.botPolicy
+                else
+                  null;
+            }
+          )
         );
 
         serviceConfig = {
