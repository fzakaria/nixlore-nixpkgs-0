From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uwsgi: add extraArgs option
Date: Sun, 06 Dec 2026 17:52:26 +0000
Message-ID: <598395.patch.844d546a7ef8@nixpkgs.nixlore.dev>
In-Reply-To: <598395@nixpkgs.nixlore.dev>
References: <598395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598395/commits/844d546a7ef863b388ba96f9a44851d0d2fa0226
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this to be able to make my uwsgi socket group-readable.
---
 nixos/modules/services/web-servers/uwsgi.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index 9708e769e2c0..6c370466db62 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -203,6 +203,13 @@ in
           :::
         '';
       };
+
+      extraArgs = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "--chmod-socket=664" ];
+        description = "Extra command line arguments for uwsgi.";
+      };
     };
   };
 
@@ -217,7 +224,7 @@ in
         User = cfg.user;
         Group = cfg.group;
         Type = "notify";
-        ExecStart = "${cfg.package}/bin/uwsgi --json ${buildCfg "server" cfg.instance}/server.json";
+        ExecStart = "${cfg.package}/bin/uwsgi ${escapeShellArgs cfg.extraArgs} --json ${buildCfg "server" cfg.instance}/server.json";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStop = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
         NotifyAccess = "main";
