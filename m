From: "sovereignintegritysystems" <heartitbroken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: fix mount: command not found on foreign-distro hosts
Date: Sun, 21 Jun 2026 05:07:15 +0000
Message-ID: <533826.patch.635edd657fcd@nixpkgs.nixlore.dev>
In-Reply-To: <533826@nixpkgs.nixlore.dev>
References: <533826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533826/commits/635edd657fcda1b81c8805b6092905aaf8822881
X-GitHub-Login: sovereignintegritysystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-enter runs bash --login, which sources the target system's
/etc/profile and resets PATH to the NixOS profile paths. On NixOS,
mount lives at /run/wrappers/bin/mount — a suid wrapper created by
wrappers.service at first boot. That service has not run during
installation, so the heredoc inside nixos-enter fails immediately:

  bash: line 10: mount: command not found

nixos-install already has util-linux in its outer PATH. Fix: resolve
mount and umount to absolute paths before entering the chroot, export
them as env vars, and reference them inside the (single-quoted) heredoc.
The inner bash inherits the env and expands $mountBin/$umountBin;
absolute store paths survive the --login PATH reset and are accessible
inside the chroot because nixos-enter bind-mounts the Nix store.
---
 .../by-name/ni/nixos-install/nixos-install.sh | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 18e634abdcc8..44eb1f97e1b0 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -306,7 +306,18 @@ if [[ -z $noBootLoader ]]; then
     echo "installing the boot loader..."
     # Grub needs an mtab.
     ln -sfn /proc/mounts "$mountPoint"/etc/mtab
-    export mountPoint
+    # Resolve mount/umount from nixos-install's own PATH before entering the chroot.
+    # nixos-enter runs bash --login which sources the target's /etc/profile, resetting
+    # PATH to NixOS profile paths. On a running NixOS system, mount lives at
+    # /run/wrappers/bin/mount (a suid wrapper created by wrappers.service at first
+    # boot). That service has not run during installation, so the chroot cannot find
+    # mount, and the heredoc exits immediately with "mount: command not found".
+    # Exporting the resolved absolute store paths sidesteps the issue: they survive
+    # the --login PATH reset and are accessible inside the chroot because nixos-enter
+    # bind-mounts the Nix store.
+    mountBin="$(command -v mount)"
+    umountBin="$(command -v umount)"
+    export mountPoint mountBin umountBin
     NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -c "$(cat <<'EOF'
       set -e
       # Clear the cache for executable locations. They were invalidated by the chroot.
@@ -316,11 +327,10 @@ if [[ -z $noBootLoader ]]; then
       # the root with `nixos-enter`.
       # Without this the bootloader installation may fail due to options that
       # contain paths referenced during evaluation, like initrd.secrets.
-      # when not root, re-execute the script in an unshared namespace
-      mount --rbind --mkdir / "$mountPoint"
-      mount --make-rslave "$mountPoint"
+      "$mountBin" --rbind --mkdir / "$mountPoint"
+      "$mountBin" --make-rslave "$mountPoint"
       /run/current-system/bin/switch-to-configuration boot
-      umount -R "$mountPoint" && (rmdir "$mountPoint" 2>/dev/null || true)
+      "$umountBin" -R "$mountPoint" && (rmdir "$mountPoint" 2>/dev/null || true)
 EOF
 )"
 fi
