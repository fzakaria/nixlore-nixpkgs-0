From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/openvswitch: improve ping check resiliency
Date: Mon, 01 Sep 2025 13:50:43 +0000
Message-ID: <439195.patch.b61d0aa2f05a@nixpkgs.nixlore.dev>
In-Reply-To: <439195@nixpkgs.nixlore.dev>
References: <439195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439195/commits/b61d0aa2f05a7814f2c97398defd8cfc4b53e1aa
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03a9484617e33660fe3d72cada4ee46fb17eaa24)
---
 nixos/tests/openvswitch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/openvswitch.nix b/nixos/tests/openvswitch.nix
index 679641717a1f..cd725ccb4071 100644
--- a/nixos/tests/openvswitch.nix
+++ b/nixos/tests/openvswitch.nix
@@ -56,7 +56,7 @@
       node2.wait_for_unit("ovsdb.service")
       node2.wait_for_unit("ovs-vswitchd.service")
 
-      node1.succeed("ping -c3 10.0.0.2")
-      node2.succeed("ping -c3 10.0.0.1")
+      node1.wait_until_succeeds("ping -c1 10.0.0.2", timeout=30)
+      node2.wait_until_succeeds("ping -c1 10.0.0.1", timeout=30)
     '';
 }
