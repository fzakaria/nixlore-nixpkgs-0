From: "Adam Rizkalla" <ajarizzo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixosTests.zenohd: fix test flakiness by adding QoS1 to mqtt pub
Date: Tue, 09 Jun 2026 19:43:16 +0000
Message-ID: <530057.patch.834f739fc543@nixpkgs.nixlore.dev>
In-Reply-To: <530057@nixpkgs.nixlore.dev>
References: <530057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530057/commits/834f739fc5437e8a227be6e651a2b12ae72f31b8
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <ajarizzo@gmail.com>
(cherry picked from commit 7aec9083481b64ea64fb7cd66d208ab142efacc2)
---
 nixos/tests/zenohd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/zenohd.nix b/nixos/tests/zenohd.nix
index ee1959e86c48..04f423057899 100644
--- a/nixos/tests/zenohd.nix
+++ b/nixos/tests/zenohd.nix
@@ -84,7 +84,7 @@
     client.wait_for_unit("multi-user.target")
 
     for be in ["fs", "rocksdb", "mem" ]:
-      client.succeed(f"mosquitto_pub -h router -t {be}/test -m hello")
+      client.succeed(f"mosquitto_pub -q 1 -h router -t {be}/test -m hello")
       client.succeed(f"curl router:8000/{be}/test | grep hello")
   '';
 }
