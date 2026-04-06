From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libguestfs-with-appliance-nix: init
Date: Mon, 06 Apr 2026 20:26:22 +0000
Message-ID: <507367.patch.8ba4b7a7d6e2@nixpkgs.nixlore.dev>
In-Reply-To: <507367@nixpkgs.nixlore.dev>
References: <507367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507367/commits/8ba4b7a7d6e2cb719025fd49815782d32a0d040a
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-9p-virtfs.patch                       | 26 +++++++++++++++
 .../libguestfs-with-appliance-nix/package.nix | 32 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/li/libguestfs-with-appliance-nix/nix-9p-virtfs.patch
 create mode 100644 pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix

diff --git a/pkgs/by-name/li/libguestfs-with-appliance-nix/nix-9p-virtfs.patch b/pkgs/by-name/li/libguestfs-with-appliance-nix/nix-9p-virtfs.patch
new file mode 100644
index 000000000000..3b428a0268af
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-with-appliance-nix/nix-9p-virtfs.patch
@@ -0,0 +1,26 @@
+--- a/lib/launch-direct.c
++++ b/lib/launch-direct.c
+@@ -735,4 +735,21 @@
+   }
+
+   /* Create the virtio serial bus. */
++
++  /* Share host paths into the appliance via 9p if requested.
++   * Used by the Nix-built appliance to access /nix/store at runtime
++   * instead of baking the full store closure into the root image.
++   */
++  {
++    const char *virtfs_path = getenv ("LIBGUESTFS_NIX_9P");
++    if (virtfs_path && virtfs_path[0]) {
++      start_list ("-virtfs") {
++        append_list ("local");
++        append_list_format ("path=%s", virtfs_path);
++        append_list ("security_model=none");
++        append_list ("mount_tag=nix-store");
++        append_list ("readonly=on");
++      } end_list ();
++    }
++  }
+   arg ("-device", VIRTIO_DEVICE_NAME ("virtio-serial"));
+
+   /* Create the serial console. */
diff --git a/pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix b/pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix
new file mode 100644
index 000000000000..2bae70cebaf3
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  libguestfs,
+  libguestfs-appliance-nix,
+  qemu_kvm,
+}:
+
+# Like libguestfs-with-appliance, but uses the Nix-built 9p-backed appliance.
+# Patches libguestfs to share /nix/store into the VM via virtio-9p, and
+# wraps all binaries to set LIBGUESTFS_NIX_9P=/nix/store.
+# Uses qemu_kvm instead of full qemu since the appliance is host-arch only.
+(libguestfs.override {
+  appliance = libguestfs-appliance-nix;
+  qemu = qemu_kvm;
+}).overrideAttrs
+  (prevAttrs: {
+    patches = (prevAttrs.patches or [ ]) ++ [
+      # Adds support for LIBGUESTFS_NIX_9P env var to share a host path
+      # into the appliance VM via virtio-9p.
+      ./nix-9p-virtfs.patch
+    ];
+
+    extraWrapArgs = prevAttrs.extraWrapArgs ++ [
+      "--set"
+      "LIBGUESTFS_NIX_9P"
+      "/nix/store"
+    ];
+
+    meta = prevAttrs.meta // {
+      maintainers = with lib.maintainers; [ illustris ];
+    };
+  })
