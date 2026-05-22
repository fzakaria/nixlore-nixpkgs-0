From: "Bastian Kupka" <bastian.kupka@my-itbk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: fix config file name
Date: Fri, 22 May 2026 14:03:57 +0000
Message-ID: <523046.patch.120dc0970226@nixpkgs.nixlore.dev>
In-Reply-To: <523046@nixpkgs.nixlore.dev>
References: <523046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523046/commits/120dc0970226c699535e8306dd4dfb0da2356ae7
X-GitHub-Login: bk-debug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config file must have the name of the cluster

https://docs.ceph.com/en/latest/install/manual-deployment/#monitor-bootstrapping
---
 nixos/modules/services/network-filesystems/ceph.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index c5d7e365fe67..057fef16f8af 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -409,7 +409,7 @@ in
       lib.optional (cfg.global.monInitialMembers == null)
         "Not setting up a list of members in monInitialMembers requires that you set the host variable for each mon daemon or else the cluster won't function";
 
-    environment.etc."ceph/ceph.conf".text =
+    environment.etc."ceph/${cfg.global.clusterName}.conf".text =
       let
         # Merge the extraConfig set for mgr daemons, as mgr don't have their own section
         globalSection = expandCamelCaseAttrs (
