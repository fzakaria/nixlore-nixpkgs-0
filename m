From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nebula: enable reloadable configuration
Date: Mon, 28 Jul 2025 01:21:26 +0000
Message-ID: <428961.patch.baa6c578b4ae@nixpkgs.nixlore.dev>
In-Reply-To: <428961@nixpkgs.nixlore.dev>
References: <428961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428961/commits/baa6c578b4ae24f7c9612da43b1725d22a21c84a
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

optional support for reloading instead of restarting. This also moves
the config into /etc/nebula-config-${netName}.yml regardless of
enableReload.
---
 nixos/modules/services/networking/nebula.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 81a50f60bd44..2cc7703f6ca4 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -60,6 +60,16 @@ in
                 example = "/etc/nebula/host.key";
               };
 
+              enableReload = lib.mkOption {
+                type = lib.types.bool;
+                default = false;
+                description = ''
+                  Enable automatic config reload on config change.
+                  This setting is not enabled by default as nix cannot determine if the config change is reloadable.
+                  Please refer to the [config reference](https://nebula.defined.net/docs/config/) for documentation on reloadable changes.
+                '';
+              };
+
               staticHostMap = lib.mkOption {
                 type = lib.types.attrsOf (lib.types.listOf (lib.types.str));
                 default = { };
@@ -278,6 +288,8 @@ in
             ];
             before = [ "sshd.service" ];
             wantedBy = [ "multi-user.target" ];
+            restartTriggers = lib.optional (!netCfg.enableReload) configFile;
+            reloadTriggers = lib.optional netCfg.enableReload configFile;
             serviceConfig = {
               Type = "notify";
               Restart = "always";
