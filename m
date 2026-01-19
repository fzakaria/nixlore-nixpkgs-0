From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/php-fpm: add opt-out option for socket activation
Date: Mon, 19 Jan 2026 04:25:34 +0000
Message-ID: <481526.patch.51ca9db3cd52@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526/commits/51ca9db3cd524bf1ed098fd40ef5a178649b484b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/phpfpm/default.nix    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index d3c4feedf4c6..2461d2f3184a 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -66,6 +66,15 @@ let
           example = "${runtimeDir}/<name>.sock";
         };
 
+        socketActivation = mkOption {
+          type = types.bool;
+          default = true;
+          example = false;
+          description = ''
+            Let the socket be managed by systemd.
+          '';
+        };
+
         listen = mkOption {
           type = types.str;
           default = "";
@@ -294,17 +303,20 @@ in
           Backlog = poolOpts.settings."listen.backlog";
         };
       }
-    ) cfg.pools;
+    ) (lib.filterAttrs (_: poolOpts: poolOpts.socketActivation) cfg.pools);
 
     systemd.services = mapAttrs' (
       pool: poolOpts:
       nameValuePair "phpfpm-${pool}" {
         description = "PHP FastCGI Process Manager service for pool ${pool}";
         after = [ "network.target" ];
-        wantedBy = [ "phpfpm.target" ];
+        wantedBy = [
+          "phpfpm.target"
+        ]
+        ++ (lib.optionals (!poolOpts.socketActivation) [ "multi-user.target" ]);
         partOf = [ "phpfpm.target" ];
         documentation = [ "man:php-fpm(8)" ];
-        environment.FPM_SOCKETS = "${poolOpts.socket}=3";
+        environment.FPM_SOCKETS = lib.mkIf poolOpts.socketActivation "${poolOpts.socket}=3";
         serviceConfig =
           let
             cfgFile = fpmCfgFile pool poolOpts;
