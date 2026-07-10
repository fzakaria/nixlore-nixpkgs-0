From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/headscale: deprecate `settings.ephemeral_node_inactivity_timeout`
Date: Fri, 10 Jul 2026 01:45:11 +0000
Message-ID: <540175.patch.88db3956dd19@nixpkgs.nixlore.dev>
In-Reply-To: <540175@nixpkgs.nixlore.dev>
References: <540175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540175/commits/88db3956dd19181c958598bcfb26209d08a7a8cd
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* settings.ephemeral_node_inactivity_timeout deprecated in upstream
  since `v0.29.0` (see: https://github.com/juanfont/headscale/blob/v0.29.0/CHANGELOG.md?plain=1#L299)
* `settings.ephemeral_node_inactivity_timeout` ->
  `settings.node.ephemeral.node_inactivity`

Resolves: #538040
---
 .../modules/services/networking/headscale.nix | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index be868cfff8a6..e8a1d63b5620 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -110,6 +110,15 @@ in
               example = "https://myheadscale.example.com:443";
             };
 
+            node.ephemeral.inactivity_timeout = lib.mkOption {
+              type = lib.types.str;
+              default = "30m";
+              description = ''
+                Time before an inactive ephemeral node is deleted.
+              '';
+              example = "5m";
+            };
+
             noise.private_key_path = lib.mkOption {
               type = lib.types.path;
               default = "${dataDir}/noise_private.key";
@@ -201,15 +210,6 @@ in
               };
             };
 
-            ephemeral_node_inactivity_timeout = lib.mkOption {
-              type = lib.types.str;
-              default = "30m";
-              description = ''
-                Time before an inactive ephemeral node is deleted.
-              '';
-              example = "5m";
-            };
-
             database = {
               type = lib.mkOption {
                 type = lib.types.enum [
@@ -609,10 +609,23 @@ in
       [ "services" "headscale" "derp" "urls" ]
       [ "services" "headscale" "settings" "derp" "urls" ]
     )
-    (mkRenamedOptionModule
-      [ "services" "headscale" "ephemeralNodeInactivityTimeout" ]
-      [ "services" "headscale" "settings" "ephemeral_node_inactivity_timeout" ]
-    )
+    (mkRenamedOptionModuleWith {
+      from = [
+        "services"
+        "headscale"
+        "settings"
+        "ephemeral_node_inactivity_timeout"
+      ];
+      to = [
+        "services"
+        "headscale"
+        "settings"
+        "node"
+        "ephemeral"
+        "inactivity_timeout"
+      ];
+      sinceRelease = 2611;
+    })
     (mkRenamedOptionModule
       [ "services" "headscale" "logLevel" ]
       [ "services" "headscale" "settings" "log" "level" ]
