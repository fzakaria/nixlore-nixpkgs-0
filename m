From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.ceph-single-node-bluestore: wait for daemons to stop before restarting
Date: Sat, 31 Oct 2026 13:39:50 +0000
Message-ID: <581408.patch.e0ebd6c0afcd@nixpkgs.nixlore.dev>
In-Reply-To: <581408@nixpkgs.nixlore.dev>
References: <581408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581408/commits/e0ebd6c0afcdecb6d5cab14696c8d6a7e2d79d23
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 in Zoo Code, human review
---
 nixos/tests/ceph-single-node-bluestore.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/ceph-single-node-bluestore.nix b/nixos/tests/ceph-single-node-bluestore.nix
index 192f6de94a84..98959abf1d96 100644
--- a/nixos/tests/ceph-single-node-bluestore.nix
+++ b/nixos/tests/ceph-single-node-bluestore.nix
@@ -229,6 +229,13 @@ let
 
     # Shut down ceph by stopping ceph.target.
     monA.succeed("systemctl stop ceph.target")
+    # `systemctl stop ceph.target` returns before the daemons have stopped:
+    # it only waits for `ceph.target` itself, which stops immediately.
+    # Wait until they all have, otherwise the `systemctl start` below
+    # cancels their pending stop jobs, and they are not restarted.
+    monA.wait_until_fails(
+        "systemctl list-units --no-legend --state=active,activating,deactivating,reloading 'ceph-*.service' | grep ."
+    )
 
     # Start it up
     monA.succeed("systemctl start ceph.target")
