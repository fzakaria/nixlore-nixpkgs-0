From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Partially revert "nixos/bcachefs: remove linuxPackages_latest requirement"
Date: Tue, 23 Sep 2025 07:45:22 +0000
Message-ID: <445441.patch.f93738d6a24e@nixpkgs.nixlore.dev>
In-Reply-To: <445441@nixpkgs.nixlore.dev>
References: <445441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445441/commits/f93738d6a24e3be8bdada1a9f6613b8864ac1607
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit afbaa572ed2747442bf2256ddb2572a4066fe78f.

Bcachefs upstream recommends using the latest kernel for best compatibility.
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 1afc60b970a1..20324a144362 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -231,6 +231,10 @@ in
     lib.mkMerge [
       {
         inherit assertions;
+
+        # Bcachefs upstream recommends using the latest kernel
+        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
+
         # needed for systemd-remount-fs
         system.fsPackages = [ cfg.package ];
         services.udev.packages = [ cfg.package ];
