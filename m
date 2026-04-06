From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] guestfs-tools-nix: init
Date: Mon, 06 Apr 2026 20:26:23 +0000
Message-ID: <507367.patch.4966c0c32b67@nixpkgs.nixlore.dev>
In-Reply-To: <507367@nixpkgs.nixlore.dev>
References: <507367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507367/commits/4966c0c32b67c080214342e66ff3ea54c2a1997a
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guestfs-tools-nix/package.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gu/guestfs-tools-nix/package.nix

diff --git a/pkgs/by-name/gu/guestfs-tools-nix/package.nix b/pkgs/by-name/gu/guestfs-tools-nix/package.nix
new file mode 100644
index 000000000000..25dbe3e9d38c
--- /dev/null
+++ b/pkgs/by-name/gu/guestfs-tools-nix/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  guestfs-tools,
+  libguestfs-with-appliance-nix,
+  passt,
+  qemu_kvm,
+}:
+
+# guestfs-tools built against the Nix-built 9p-backed appliance.
+# LIBGUESTFS_NIX_9P=/nix/store is set so the libguestfs launch-direct
+# patch adds the -virtfs share to QEMU.
+# passt is added to PATH so libguestfs uses it as the user-mode network
+# backend instead of falling back to -netdev user (QEMU slirp).
+(guestfs-tools.override {
+  libguestfs-with-appliance = libguestfs-with-appliance-nix;
+  qemu = qemu_kvm;
+}).overrideAttrs
+  (prevAttrs: {
+    extraWrapArgs = prevAttrs.extraWrapArgs ++ [
+      "--set"
+      "LIBGUESTFS_NIX_9P"
+      "/nix/store"
+      "--prefix"
+      "PATH"
+      ":"
+      "${passt}/bin"
+    ];
+
+    meta = prevAttrs.meta // {
+      maintainers = with lib.maintainers; [ illustris ];
+      hydraPlatforms = [ "x86_64-linux" ];
+    };
+  })
