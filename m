From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix cis hardening
Date: Tue, 07 Oct 2025 17:35:50 +0000
Message-ID: <449578.patch.3f9f3d2ebaca@nixpkgs.nixlore.dev>
In-Reply-To: <449578@nixpkgs.nixlore.dev>
References: <449578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449578/commits/3f9f3d2ebaca33d44da84d02cc9043a7cb13cb36
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/rke2/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index 6e0cfd9df3fe..b40069b43d07 100644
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
@@ -316,7 +324,7 @@ in
             ++ (lib.optional cfg.selinux "--selinux")
             ++ (lib.optional (cfg.role == "server" && cfg.cni != "canal") "--cni=${cfg.cni}")
             ++ (lib.optional cfg.cisHardening "--profile=${
-              if cfg.package.version >= "1.25" then "cis-1.23" else "cis-1.6"
+              if cfg.package.version >= "1.29" then "cis" else "cis-1.23"
             }")
             ++ cfg.extraFlags
           )
