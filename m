From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lix: don't emit an empty lix-daemon-xp1.socket unit
Date: Wed, 11 Nov 2026 16:19:26 +0000
Message-ID: <586793.patch.661d476fbb49@nixpkgs.nixlore.dev>
In-Reply-To: <586793@nixpkgs.nixlore.dev>
References: <586793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586793/commits/661d476fbb49055e86f3f494598238ec0f1df783
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the wantedBy value is guarded with mkIf. When rpc-sockets is not
enabled, the value filters to empty but the nested attribute definition
still creates the socket key, so NixOS generates a unit file for it.
The current pkgs.lix (2.95) doesn't ship the xp1 units (added in Lix
2.96), so the generated file is standalone: an empty socket unit
without any Listen* directive, which systemd rejects ("bad unit file
setting" from systemd-analyze verify). The phantom unit is emitted for
every Lix setup that doesn't opt into the experimental feature.

Guard the whole attrset instead, matching the lix-daemon-xp1@ service
right below: with the feature off the definition is filtered entirely
and no unit file is emitted; with it on, the merged socket configuration
is unchanged.

Assisted-by: OpenCode coding agent (ZhipuAI GLM-5.3)
---
 nixos/modules/programs/lix.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
index 81862fe82b00..2196f35dbd44 100644
--- a/nixos/modules/programs/lix.nix
+++ b/nixos/modules/programs/lix.nix
@@ -116,7 +116,9 @@ in
         NIX_REMOTE = "daemon?protocol=any";
       };
 
-    systemd.sockets."lix-daemon-xp1".wantedBy = lib.mkIf enableExperimentalRpc [ "sockets.target" ];
+    systemd.sockets."lix-daemon-xp1" = lib.mkIf enableExperimentalRpc {
+      wantedBy = [ "sockets.target" ];
+    };
 
     systemd.services."lix-daemon-xp1@" = lib.mkIf enableExperimentalRpc (
       lib.mkMerge [
