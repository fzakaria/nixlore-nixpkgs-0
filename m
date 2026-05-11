From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ntfs: add option to force use new NTFS(NTFSPLUS) module
Date: Mon, 11 May 2026 17:01:21 +0000
Message-ID: <519075.patch.9579096e1871@nixpkgs.nixlore.dev>
In-Reply-To: <519075@nixpkgs.nixlore.dev>
References: <519075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519075/commits/9579096e18718f3eacb6510e0eec64950384692e
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/ntfs.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/ntfs.nix b/nixos/modules/tasks/filesystems/ntfs.nix
index b056e8b654e6..112e928b3879 100644
--- a/nixos/modules/tasks/filesystems/ntfs.nix
+++ b/nixos/modules/tasks/filesystems/ntfs.nix
@@ -24,6 +24,17 @@
         system.fsPackages = [ pkgs.ntfsprogs-plus ];
       }
     )
+    (lib.mkIf
+      (config.boot.supportedFilesystems.ntfsplus or false && config.boot.kernelPackages.kernelOlder "7.1")
+      {
+        boot = {
+          blacklistedKernelModules = [ "ntfs3" ];
+          extraModulePackages = [
+            config.boot.kernelPackages.ntfs
+          ];
+        };
+      }
+    )
     (lib.mkIf
       (
         (
