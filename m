From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] nixos/bcachefs: Use out-of-tree module when possible.
Date: Fri, 03 Oct 2025 10:34:29 +0000
Message-ID: <448195.patch.41921adbc6db@nixpkgs.nixlore.dev>
In-Reply-To: <448195@nixpkgs.nixlore.dev>
References: <448195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448195/commits/41921adbc6db29de772e98a5f3108a84b0fc5f74
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(partially cherry picked from commit 89e7815828309ca77cfa37930f9d1998048f65f6)
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 9fb78deb9e32..6ac728bfaeba 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -230,6 +230,14 @@ in
           }
         ];
 
+        warnings = lib.mkIf config.boot.kernelPackages.bcachefs.meta.broken [
+          ''
+            Using unmaintained in-tree bcachefs kernel module. This
+            will be removed in 26.05. Please use a kernel supported
+            by the out-of-tree module package.
+          ''
+        ];
+
         # Bcachefs upstream recommends using the latest kernel
         boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
 
@@ -237,6 +245,10 @@ in
         system.fsPackages = [ cfg.package ];
         services.udev.packages = [ cfg.package ];
 
+        boot.extraModulePackages = lib.optionals (!config.boot.kernelPackages.bcachefs.meta.broken) [
+          config.boot.kernelPackages.bcachefs
+        ];
+
         systemd = {
           packages = [ cfg.package ];
           services = lib.mapAttrs' (mkUnits "") (
