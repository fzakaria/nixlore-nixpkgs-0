From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ceph: ensure radosgw-admin is available to ceph-mgr service
Date: Wed, 18 Mar 2026 03:13:04 +0000
Message-ID: <500909.patch.5d2db0b956d3@nixpkgs.nixlore.dev>
In-Reply-To: <500909@nixpkgs.nixlore.dev>
References: <500909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500909/commits/5d2db0b956d3487922023bbd04dded7940cf0f37
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ceph.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index c5d7e365fe67..eb1b131c408d 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -61,6 +61,7 @@ let
           5;
       startLimitIntervalSec = 60 * 30; # 30 mins
 
+      path = [ ceph.out ];
       serviceConfig = {
         LimitNOFILE = 1048576;
         LimitNPROC = 1048576;
