From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] restore etcd user
Date: Tue, 07 Oct 2025 17:35:52 +0000
Message-ID: <449578.patch.ad0f7444e3c3@nixpkgs.nixlore.dev>
In-Reply-To: <449578@nixpkgs.nixlore.dev>
References: <449578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449578/commits/ad0f7444e3c375afdcdc8c21637ac726b2ba0b5e
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/rke2/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index 941e81ddc10f..b40069b43d07 100644
--- a/nixos/modules/services/cluster/rke2/default.nix
+++ b/nixos/modules/services/cluster/rke2/default.nix
@@ -258,6 +258,14 @@ in
       "kernel.panic_on_oops" = 1;
     };
 
+    users = lib.mkIf cfg.cisHardening {
+      users.etcd = {
+        group = "etcd";
+        isSystemUser = true;
+      };
+      groups.etcd = { };
+    };
+
     systemd.services."rke2-${cfg.role}" = {
       description = "Rancher Kubernetes Engine v2";
       documentation = [ "https://github.com/rancher/rke2#readme" ];
