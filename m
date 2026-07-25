From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: remove obsolete tools symlink
Date: Sat, 25 Jul 2026 06:43:38 +0000
Message-ID: <545514.patch.84f84f6bd1ef@nixpkgs.nixlore.dev>
In-Reply-To: <545514@nixpkgs.nixlore.dev>
References: <545514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545514/commits/84f84f6bd1efbd5e40f33d62277eaff4a7be2d43
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.grafana stopped installing share/grafana/tools in 608db26178c297c306d3739d21df101b63fd1800.
---
 nixos/modules/services/monitoring/grafana.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 9335c08bf3d1..2d981701ee7b 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -2090,7 +2090,6 @@ in
       serviceConfig = {
         ExecStartPre = [
           "${lib.getExe' pkgs.coreutils "ln"} -fs ${cfg.package}/share/grafana/conf ${cfg.dataDir}"
-          "${lib.getExe' pkgs.coreutils "ln"} -fs ${cfg.package}/share/grafana/tools ${cfg.dataDir}"
         ];
         ExecStart = "${lib.getExe cfg.package} server -homepath ${cfg.dataDir} -config ${configFile}";
 
