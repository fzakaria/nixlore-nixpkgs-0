From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/cloudflared: add support for environmentFile
Date: Thu, 24 Jul 2025 05:05:54 +0000
Message-ID: <427964.patch.92b8d4d92840@nixpkgs.nixlore.dev>
In-Reply-To: <427964@nixpkgs.nixlore.dev>
References: <427964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427964/commits/92b8d4d92840d08318a4da1099e989f5ab876525
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/cloudflared.nix       | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index d0ff7691dfaf..f9a62fe8d125 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -240,6 +240,20 @@ in
                 example = "/path/to/my/token_file";
               };
 
+              environmentFile = lib.mkOption {
+                type = with lib.types; nullOr path;
+                default = null;
+                example = "/run/secrets/cloudflared.env";
+                description = ''
+                  The environment file Cloudflare tunnel will use, which can be used to set TUNNEL_TOKEN.
+
+                  Tunnel run parameters that can be set through environment variables can be found
+                  [here](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/configure-tunnels/cloudflared-parameters/run-parameters)
+
+                  The Environment file is as defined in {manpage}`systemd.exec(5)`.
+                '';
+              };
+
               warp-routing = {
                 enabled = lib.mkOption {
                   type = with lib.types; nullOr bool;
@@ -461,14 +475,17 @@ in
             (lib.optional (tunnel.tokenFile != null) "credentials.json:${tunnel.tokenFile}")
             (lib.optional (certFile != null) "cert.pem:${certFile}")
           ];
+          EnvironmentFile = lib.optional (tunnel.environmentFile != null) tunnel.environmentFile;
 
           ExecStart =
             if tunnel.token != null then
               "${cfg.package}/bin/cloudflared tunnel run --token ${lib.escapeShellArg tunnel.token}"
             else if tunnel.tokenFile != null then
               ''${cfg.package}/bin/cloudflared tunnel run --token-file "$CREDENTIALS_DIRECTORY/credentials.json"''
+            else if tunnel.credentialsFile != null then
+              "${cfg.package}/bin/cloudflared tunnel --config=${mkConfigFile} --no-autoupdate run"
             else
-              "${cfg.package}/bin/cloudflared tunnel --config=${mkConfigFile} --no-autoupdate run";
+              "${cfg.package}/bin/cloudflared tunnel run";
           Restart = "on-failure";
           DynamicUser = true;
         };
