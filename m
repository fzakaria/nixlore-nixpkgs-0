From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] linuxPackages: 6.12 -> 6.18
Date: Mon, 09 Feb 2026 12:39:35 +0000
Message-ID: <488714.patch.efcd42d1bd87@nixpkgs.nixlore.dev>
In-Reply-To: <488714@nixpkgs.nixlore.dev>
References: <488714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488714/commits/efcd42d1bd8755589b48d3b7c24cad5384230b34
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 +-
 nixos/modules/tasks/filesystems/bcachefs.nix      | 3 ---
 pkgs/top-level/linux-kernels.nix                  | 2 +-
 3 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 2396dcef6fa3..83e38523f57c 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -4,7 +4,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- The default kernel package has been updated from 6.12 to 6.18. All supported kernels remain available.
 
 ## New Modules {#sec-release-26.05-new-modules}
 
diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index d6d08f232738..481773991206 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -242,9 +242,6 @@ in
           }
         ];
 
-        # Use LTS that bcachefs is compatible with.
-        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_6_18;
-
         # needed for systemd-remount-fs
         system.fsPackages = [ cfg.package ];
         services.udev.packages = [ cfg.package ];
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 25903de56d17..553e76c88f98 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -812,7 +812,7 @@ in
   );
 
   packageAliases = {
-    linux_default = packages.linux_6_12;
+    linux_default = packages.linux_6_18;
     # Update this when adding the newest kernel major version!
     linux_latest = packages.linux_6_19;
     linux_rt_default = packages.linux_rt_5_15;
