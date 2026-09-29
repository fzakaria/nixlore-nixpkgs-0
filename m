From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/beszel-agent: Fix ZFS pool monitoring
Date: Tue, 29 Sep 2026 20:55:16 +0000
Message-ID: <568382.patch.a5438157cf9f@nixpkgs.nixlore.dev>
In-Reply-To: <568382@nixpkgs.nixlore.dev>
References: <568382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568382/commits/a5438157cf9fc0750be9a4fdb1b805bd35d06c6b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on my setup, requires mounting `/dev/zfs` read-write in order to
function.
---
 nixos/modules/services/monitoring/beszel-agent.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index dda4e96306c1..f939b5a7e13e 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -278,7 +278,10 @@ in
         AmbientCapabilities = serviceCapabilities;
         CapabilityBoundingSet = serviceCapabilities;
 
-        DeviceAllow = lib.mkIf (deviceAllowList != [ ]) deviceAllowList;
+        # /dev/zfs MUST be mounted rw, mounting read-only does not work
+        DeviceAllow =
+          (lib.mkIf (deviceAllowList != [ ]) deviceAllowList)
+          ++ lib.optionals config.boot.zfs.enabled [ "/dev/zfs rw" ];
 
         LockPersonality = true;
         NoNewPrivileges = !cfg.smartmon.enable;
