From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] revert etcd change
Date: Tue, 07 Oct 2025 17:35:51 +0000
Message-ID: <449578.patch.50318cc3b3a4@nixpkgs.nixlore.dev>
In-Reply-To: <449578@nixpkgs.nixlore.dev>
References: <449578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449578/commits/50318cc3b3a461610a53dff70f8208ff138c72fa
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/rke2/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index b40069b43d07..941e81ddc10f 100644
--- a/nixos/modules/services/cluster/rke2/default.nix
+++ b/nixos/modules/services/cluster/rke2/default.nix
@@ -258,14 +258,6 @@ in
       "kernel.panic_on_oops" = 1;
     };
 
-    users = lib.mkIf cfg.cisHardening {
-      users.etcd = {
-        group = "etcd";
-        isSystemUser = true;
-      };
-      groups.etcd = { };
-    };
-
     systemd.services."rke2-${cfg.role}" = {
       description = "Rancher Kubernetes Engine v2";
       documentation = [ "https://github.com/rancher/rke2#readme" ];
