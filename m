From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/openvswitch: use RestartMode=direct
Date: Wed, 02 Sep 2026 02:00:50 +0000
Message-ID: <558973.patch.00fc29ec122e@nixpkgs.nixlore.dev>
In-Reply-To: <558973@nixpkgs.nixlore.dev>
References: <558973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558973/commits/00fc29ec122eb43e41de0f1c232f17d9e966b35f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream enabled it for its units to avoid cascade failures.

https://github.com/openvswitch/ovs/commit/e80b5d3a4375b9cb7e74bcac5aab0d07274e5078
---
 nixos/modules/virtualisation/openvswitch.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index 4e75d1677955..2f2b4f4ab96d 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -105,6 +105,7 @@ in
               /var/db/openvswitch/conf.db
           '';
           Restart = "always";
+          RestartMode = "direct";
           RestartSec = 3;
           PIDFile = "/run/openvswitch/ovsdb.pid";
           # Use service type 'forking' to correctly determine when ovsdb-server is ready.
@@ -131,6 +132,7 @@ in
           # Use service type 'forking' to correctly determine when vswitchd is ready.
           Type = "forking";
           Restart = "always";
+          RestartMode = "direct";
           RestartSec = 3;
         };
       };
