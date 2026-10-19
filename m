From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixos/portmaster: remove unused service settings
Date: Mon, 19 Oct 2026 13:09:45 +0000
Message-ID: <575990.patch.336564a03e46@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/336564a03e46c1725391062e11d21ddbcff8f64c
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These came from upstream's unit file but have no effect with
Portmaster 2:
- PIDFile: portmaster-core no longer writes core-lock.pid.
- RestartPreventExitStatus=24: no code path exits with 24.
- LOGLEVEL=info: portmaster-core never reads it; upstream's own unit
  only starts passing it as --log in 2.2.5. Use settings or extraArgs
  to set the log level.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/modules/services/networking/portmaster.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index 161e4c38107b..ef729845cb59 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -769,7 +769,6 @@ in
             ExecStopPost = "-${getExe' cfg.package "portmaster-core"} recover-iptables";
             Restart = "on-failure";
             RestartSec = "10";
-            RestartPreventExitStatus = "24";
             User = "root";
             Group = "root";
             LockPersonality = true;
@@ -777,7 +776,6 @@ in
             MemoryLow = "2G";
             NoNewPrivileges = true;
             PrivateTmp = true;
-            PIDFile = "${stateDir}/core-lock.pid";
             WorkingDirectory = stateDir;
             ProtectSystem = true;
             ReadOnlyPaths = [ builtins.storeDir ];
@@ -796,7 +794,6 @@ in
               "AF_INET"
               "AF_INET6"
             ];
-            Environment = [ "LOGLEVEL=info" ];
           };
       };
 
