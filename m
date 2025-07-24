From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/cloudflared: tokenFile use LoadCredential
Date: Thu, 24 Jul 2025 05:05:53 +0000
Message-ID: <427964.patch.972a7349823e@nixpkgs.nixlore.dev>
In-Reply-To: <427964@nixpkgs.nixlore.dev>
References: <427964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427964/commits/972a7349823e17a528e7ed77fe73d896252e3039
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflared.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 7f19235c723a..d0ff7691dfaf 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -456,15 +456,17 @@ in
         serviceConfig = {
           RuntimeDirectory = "cloudflared-tunnel-${name}";
           RuntimeDirectoryMode = "0400";
-          LoadCredential = [
-            (lib.optional (tunnel.credentialsFile != null) ("credentials.json:${tunnel.credentialsFile}"))
-          ] ++ (lib.optional (certFile != null) "cert.pem:${certFile}");
+          LoadCredential = lib.concatLists [
+            (lib.optional (tunnel.credentialsFile != null) "credentials.json:${tunnel.credentialsFile}")
+            (lib.optional (tunnel.tokenFile != null) "credentials.json:${tunnel.tokenFile}")
+            (lib.optional (certFile != null) "cert.pem:${certFile}")
+          ];
 
           ExecStart =
             if tunnel.token != null then
               "${cfg.package}/bin/cloudflared tunnel run --token ${lib.escapeShellArg tunnel.token}"
             else if tunnel.tokenFile != null then
-              "${cfg.package}/bin/cloudflared tunnel run --token-file ${lib.escapeShellArg tunnel.token}"
+              ''${cfg.package}/bin/cloudflared tunnel run --token-file "$CREDENTIALS_DIRECTORY/credentials.json"''
             else
               "${cfg.package}/bin/cloudflared tunnel --config=${mkConfigFile} --no-autoupdate run";
           Restart = "on-failure";
@@ -481,8 +483,9 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
+    anpin
     bbigras
     bn
-    anpin
+    hey2022
   ];
 }
