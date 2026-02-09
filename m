From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: 6.12 -> 6.18
Date: Mon, 09 Feb 2026 08:14:19 +0000
Message-ID: <488642.patch.4a08e58a7191@nixpkgs.nixlore.dev>
In-Reply-To: <488642@nixpkgs.nixlore.dev>
References: <488642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488642/commits/4a08e58a71911d8f213601f13aa3cf50b4eae7fe
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump default. It's about time.
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 3 ---
 pkgs/top-level/linux-kernels.nix             | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 362f6ff32b10..481773991206 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -242,9 +242,6 @@ in
           }
         ];
 
-        # Bcachefs upstream recommends using the latest kernel
-        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
-
         # needed for systemd-remount-fs
         system.fsPackages = [ cfg.package ];
         services.udev.packages = [ cfg.package ];
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d0273b4efa10..b02d02e445a8 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -803,7 +803,7 @@ in
   );
 
   packageAliases = {
-    linux_default = packages.linux_6_12;
+    linux_default = packages.linux_6_18;
     # Update this when adding the newest kernel major version!
     linux_latest = packages.linux_6_18;
     linux_rt_default = packages.linux_rt_5_15;
