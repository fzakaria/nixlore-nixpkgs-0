From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] nixos/amazon-image: add amazonImage.storeCompression
Date: Thu, 19 Nov 2026 21:21:43 +0000
Message-ID: <590611.patch.948b2ac897fa@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/948b2ac897fae07eb1b6ba3ae57d5322e1b1136a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index a3e869f346a0..13e7d0393ce3 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -317,6 +317,18 @@ in
       '';
     };
 
+    storeCompression = mkOption {
+      type = types.enum [
+        "zstd"
+        "lz4hc"
+      ];
+      default = "zstd";
+      description = ''
+        Compression of an erofs Nix store. `"zstd"` makes a smaller image and
+        needs Linux 6.10 or later. `"lz4hc"` also works on older kernels.
+      '';
+    };
+
     registerImage = mkOption {
       type = types.submodule (
         { config, ... }:
@@ -459,8 +471,10 @@ in
         message = "amazonImage.store = \"${cfg.store}\" mounts the Nix store in the initrd, which needs boot.initrd.supportedFilesystems.erofs.";
       }
       {
-        assertion = erofsStore -> lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.10";
-        message = "amazonImage.store = \"${cfg.store}\" compresses the Nix store with zstd, which needs Linux 6.10 or later.";
+        assertion =
+          erofsStore && cfg.storeCompression == "zstd"
+          -> lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.10";
+        message = "amazonImage.storeCompression = \"zstd\" needs Linux 6.10 or later; use \"lz4hc\" with older kernels.";
       }
       {
         # systemd-repart skips sources it can't find, so a glob would copy nothing without an error.
@@ -528,9 +542,9 @@ in
             Format = "erofs";
             Label = "nix-store";
             Minimize = "best";
-            Compression = "zstd";
+            Compression = cfg.storeCompression;
             # Higher levels take several times as long and save a few percent.
-            CompressionLevel = 9;
+            CompressionLevel = mkIf (cfg.storeCompression == "zstd") 9;
             # Nix creates it on start, which fails on a read-only store.
             MakeDirectories = "/.links";
           };
