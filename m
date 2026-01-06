From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapper: make snapper-timeline.service and snapper-cleanup.service as Type=oneshot
Date: Tue, 06 Jan 2026 14:35:44 +0000
Message-ID: <477457.patch.8c1cd9199f99@nixpkgs.nixlore.dev>
In-Reply-To: <477457@nixpkgs.nixlore.dev>
References: <477457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477457/commits/8c1cd9199f99f5789cad443e043f5a40be28d68a
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only does it make sense semantically, it also enables the periodic
timers to really work as expected.
---
 nixos/modules/services/misc/snapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index f4a16f7a4894..95f86d4e563d 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -298,6 +298,7 @@ in
         inherit documentation;
         requires = [ "local-fs.target" ];
         serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --timeline";
+        serviceConfig.Type = "oneshot";
       };
 
       systemd.timers.snapper-timeline = {
@@ -312,6 +313,7 @@ in
         description = "Cleanup of Snapper Snapshots";
         inherit documentation;
         serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --cleanup";
+        serviceConfig.Type = "oneshot";
       };
 
       systemd.timers.snapper-cleanup = {
