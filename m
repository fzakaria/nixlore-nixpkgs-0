From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] nixos/amazon-image: check the kernel's erofs compression options
Date: Thu, 19 Nov 2026 21:21:47 +0000
Message-ID: <590611.patch.f85d7e37db28@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/f85d7e37db280a966e16cced46f74fe55873e876
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A kernel can be new enough for zstd in erofs but built without
EROFS_FS_ZIP_ZSTD, as on nixos-26.05, and then fail to mount the store
in the initrd.

Assisted-by: Claude:claude-opus-5-5
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 33 ++++++++---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/ec2-image-store-compression.nix   | 56 +++++++++++++++++++
 3 files changed, 83 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/ec2-image-store-compression.nix

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 2b0fd49c15bb..46404fad8f13 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -64,6 +64,21 @@ let
 
   autoSize = config.virtualisation.diskSize == "auto";
   erofsStore = cfg.store != "root";
+  inherit (config.boot.kernelPackages) kernel;
+  # Kernels built from a config file list their options in `config`. nixpkgs
+  # kernels declare theirs in the structured configuration.
+  kernelOption =
+    option:
+    if (kernel.config.isSet or (_: false)) option then
+      kernel.config.getValue option
+    else
+      kernel.configfile.structuredConfig.${option}.tristate or null;
+  erofsZstd = lib.elem (kernelOption "EROFS_FS_ZIP_ZSTD") [
+    "y"
+    "m"
+  ];
+  # EROFS_FS_ZIP, which includes LZ4, is on unless something turns it off.
+  erofsLz4 = kernelOption "EROFS_FS_ZIP" != "n";
   readOnlyStore = cfg.store == "erofs";
   # systemd-repart doesn't label erofs file systems.
   storeDevice = "/dev/disk/by-partlabel/nix-store";
@@ -343,10 +358,12 @@ in
         "zstd"
         "lz4hc"
       ];
-      default = "zstd";
+      default = if erofsZstd then "zstd" else "lz4hc";
+      defaultText = lib.literalMD ''`"zstd"` if the kernel enables `EROFS_FS_ZIP_ZSTD`, otherwise `"lz4hc"`'';
       description = ''
-        Compression of an erofs Nix store. `"zstd"` makes a smaller image and
-        needs Linux 6.10 or later. `"lz4hc"` also works on older kernels.
+        Compression of an erofs Nix store. `"zstd"` makes a smaller image but
+        needs a kernel with `EROFS_FS_ZIP_ZSTD`. `"lz4hc"` only needs
+        `EROFS_FS_ZIP`, which kernels enable by default.
       '';
     };
 
@@ -492,10 +509,12 @@ in
         message = "amazonImage.store = \"${cfg.store}\" mounts the Nix store in the initrd, which needs boot.initrd.supportedFilesystems.erofs.";
       }
       {
-        assertion =
-          erofsStore && cfg.storeCompression == "zstd"
-          -> lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.10";
-        message = "amazonImage.storeCompression = \"zstd\" needs Linux 6.10 or later; use \"lz4hc\" with older kernels.";
+        assertion = erofsStore && cfg.storeCompression == "zstd" -> erofsZstd;
+        message = "amazonImage.storeCompression = \"zstd\" needs a kernel with EROFS_FS_ZIP_ZSTD. Enable it or use \"lz4hc\".";
+      }
+      {
+        assertion = erofsStore && cfg.storeCompression == "lz4hc" -> erofsLz4;
+        message = "amazonImage.storeCompression = \"lz4hc\" needs a kernel with EROFS_FS_ZIP.";
       }
       {
         # systemd-repart skips sources it can't find, so a glob would copy nothing without an error.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f808bea16fdf..0f2f5fb2b343 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -633,6 +633,7 @@ in
     imports = [ ./ec2-image.nix ];
     _module.args.store = "erofs-overlay";
   };
+  ec2-image-store-compression = pkgs.callPackage ./ec2-image-store-compression.nix { };
   ec2-image-systemd-boot = runTest {
     imports = [ ./ec2-image.nix ];
     _module.args.bootMode = "uefi";
diff --git a/nixos/tests/ec2-image-store-compression.nix b/nixos/tests/ec2-image-store-compression.nix
new file mode 100644
index 000000000000..1f3474af67c8
--- /dev/null
+++ b/nixos/tests/ec2-image-store-compression.nix
@@ -0,0 +1,56 @@
+# Checks that amazonImage.storeCompression follows what the kernel can mount.
+{
+  lib,
+  emptyFile,
+  nixos,
+}:
+let
+  eval =
+    modules:
+    (nixos (
+      [
+        ../maintainers/scripts/ec2/amazon-image.nix
+        {
+          system.stateVersion = lib.trivial.release;
+          amazonImage.store = "erofs";
+        }
+      ]
+      ++ modules
+    )).config;
+
+  failedAssertions =
+    config: map (assertion: assertion.message) (lib.filter (a: !a.assertion) config.assertions);
+
+  withoutKernelOption = option: {
+    boot.kernelPatches = [
+      {
+        name = "no-${option}";
+        patch = null;
+        structuredExtraConfig.${option} = lib.mkForce lib.kernel.no;
+      }
+    ];
+  };
+
+  withoutZstd = withoutKernelOption "EROFS_FS_ZIP_ZSTD";
+  withoutZip = withoutKernelOption "EROFS_FS_ZIP";
+
+  fires = message: config: lib.elem message (failedAssertions config);
+
+  default = eval [ ];
+  noZstd = eval [ withoutZstd ];
+in
+assert default.amazonImage.storeCompression == "zstd";
+assert failedAssertions default == [ ];
+assert noZstd.amazonImage.storeCompression == "lz4hc";
+assert failedAssertions noZstd == [ ];
+assert fires
+  ''amazonImage.storeCompression = "zstd" needs a kernel with EROFS_FS_ZIP_ZSTD. Enable it or use "lz4hc".''
+  (eval [
+    withoutZstd
+    { amazonImage.storeCompression = "zstd"; }
+  ]);
+assert fires ''amazonImage.storeCompression = "lz4hc" needs a kernel with EROFS_FS_ZIP.'' (eval [
+  withoutZip
+  withoutZstd
+]);
+emptyFile
