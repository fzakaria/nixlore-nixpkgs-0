From: "Bastian Kupka" <76225786+bk-debug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceph: fix config file name
Date: Thu, 12 Feb 2026 16:58:59 +0000
Message-ID: <489846.patch.d1e1cfab5f84@nixpkgs.nixlore.dev>
In-Reply-To: <489846@nixpkgs.nixlore.dev>
References: <489846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489846/commits/d1e1cfab5f84d444219b93ed2cc36eb106b994d5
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
