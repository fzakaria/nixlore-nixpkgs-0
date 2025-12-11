From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xfs: fix xfs_scrub and include service
Date: Thu, 11 Dec 2025 11:40:57 +0000
Message-ID: <469878.patch.1c07187c8f78@nixpkgs.nixlore.dev>
In-Reply-To: <469878@nixpkgs.nixlore.dev>
References: <469878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469878/commits/1c07187c8f784c66b10912a58042f270ce0f7e8a
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/xfs.nix | 5 +++++
 pkgs/by-name/xf/xfsprogs/package.nix    | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/xfs.nix b/nixos/modules/tasks/filesystems/xfs.nix
index 0938f677b915..01a6e4320bf8 100644
--- a/nixos/modules/tasks/filesystems/xfs.nix
+++ b/nixos/modules/tasks/filesystems/xfs.nix
@@ -18,6 +18,11 @@ in
 
     system.fsPackages = [ pkgs.xfsprogs.bin ];
 
+    systemd = {
+      packages = [ pkgs.xfsprogs.out ];
+      services.xfs_scrub_all.path = [ pkgs.util-linux.bin ]; # lsblk
+    };
+
     boot.initrd.availableKernelModules = mkIf inInitrd [
       "xfs"
       "crc32c"
diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index 8a2ce99b307e..47a6d310945f 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -65,7 +65,8 @@ stdenv.mkDerivation rec {
     for file in scrub/*.in; do
       substituteInPlace "$file" \
         --replace-quiet '@sbindir@' '/run/current-system/sw/bin' \
-        --replace-quiet '@pkg_state_dir@' '/var'
+        --replace-quiet '@stampfile@' '@pkg_state_dir@/xfs_scrub_all_media.stamp' \
+        --replace-quiet '@pkg_state_dir@' '/var/lib/xfsprogs'
     done
     patchShebangs ./install-sh
   '';
