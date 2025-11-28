From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bazarr: replace ExecStart script
Date: Fri, 28 Nov 2025 21:11:20 +0000
Message-ID: <466063.patch.29ccb5ea4a83@nixpkgs.nixlore.dev>
In-Reply-To: <466063@nixpkgs.nixlore.dev>
References: <466063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466063/commits/29ccb5ea4a8325a24f5bc57b65c1244f08b1b2c5
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index bfd708c8bbd4..a584a37d24eb 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -62,12 +62,7 @@ in
         User = cfg.user;
         Group = cfg.group;
         SyslogIdentifier = "bazarr";
-        ExecStart = pkgs.writeShellScript "start-bazarr" ''
-          ${cfg.package}/bin/bazarr \
-            --config '${cfg.dataDir}' \
-            --port ${toString cfg.listenPort} \
-            --no-update True
-        '';
+        ExecStart = "${lib.getExe cfg.package} --config '${cfg.dataDir}' --port ${toString cfg.listenPort} --no-update True";
         Restart = "on-failure";
         KillSignal = "SIGINT";
         SuccessExitStatus = "0 156";
