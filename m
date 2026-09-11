From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pretix: drop the dead pretix-web socket unit, tighten /run/pretix
Date: Fri, 11 Sep 2026 12:46:28 +0000
Message-ID: <562280.patch.53b4413e031b@nixpkgs.nixlore.dev>
In-Reply-To: <562280@nixpkgs.nixlore.dev>
References: <562280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562280/commits/53b4413e031bfe99d08cd55700522b7536b79731
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pretix.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index 9649f98349f8..8546a7b72ab6 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -564,6 +564,7 @@ in
             TimeoutStartSec = "15min";
             ExecStart = "${getExe' pythonEnv "gunicorn"} --bind unix:/run/pretix/pretix.sock ${cfg.gunicorn.extraArgs} pretix.wsgi";
             RuntimeDirectory = "pretix";
+            RuntimeDirectoryMode = "0750";
             Restart = "on-failure";
           };
         };
@@ -595,11 +596,6 @@ in
         nginx.serviceConfig.SupplementaryGroups = mkIf cfg.nginx.enable [ "pretix" ];
       };
 
-    systemd.sockets.pretix-web.socketConfig = {
-      ListenStream = "/run/pretix/pretix.sock";
-      SocketUser = "nginx";
-    };
-
     users = {
       groups.${cfg.group} = { };
       users.${cfg.user} = {
