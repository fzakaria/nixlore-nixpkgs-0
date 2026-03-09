From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nfs: crash server in lock recovery test
Date: Mon, 09 Mar 2026 22:53:37 +0000
Message-ID: <498380.patch.1ded5a7acb4d@nixpkgs.nixlore.dev>
In-Reply-To: <498380@nixpkgs.nixlore.dev>
References: <498380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498380/commits/1ded5a7acb4db9c1041d3f20890bc584febaf113
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A clean shutdown of the server releases the held locks (statd sends
SM_UNMON and clears /var/lib/nfs/sm), so after the reboot client1 could
take the lock still held by client2 and the test failed. Crash the
server instead so that lock recovery is actually exercised.
---
 nixos/tests/nfs/simple.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nfs/simple.nix b/nixos/tests/nfs/simple.nix
index fdf9c91db10c..8486db5b0ee1 100644
--- a/nixos/tests/nfs/simple.nix
+++ b/nixos/tests/nfs/simple.nix
@@ -92,7 +92,7 @@ import ../make-test-python.nix (
 
       with subtest("locks survive server reboot"):
           client1.wait_for_unit("data.mount")
-          server.shutdown()
+          server.crash()
           server.start()
           client1.succeed("touch /data/xyzzy")
           client1.fail("time flock -n -s /data/lock true")
