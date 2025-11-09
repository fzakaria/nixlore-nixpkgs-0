From: "unlsycn" <unlsycn@unlsycn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: add support for extra UEFI drivers
Date: Sun, 09 Nov 2025 06:24:18 +0000
Message-ID: <459977.patch.b5697df710db@nixpkgs.nixlore.dev>
In-Reply-To: <459977@nixpkgs.nixlore.dev>
References: <459977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459977/commits/b5697df710db14fb2e655bfbf0e4b657d58612e0
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-boot automatically loads any UEFI drivers placed in
`$ESP/EFI/systemd/drivers/` to provide additional filesystems support.

Signed-off-by: unlsycn <unlsycn@unlsycn.com>
---
 .../boot/loader/systemd-boot/systemd-boot.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 487c9995e0c8..72f1d04fdac0 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -96,6 +96,12 @@ let
             ${pkgs.coreutils}/bin/install -D /dev/null "${bootMountPoint}/${nixosDir}/.extra-files/loader/entries/"${escapeShellArg n}
           '') cfg.extraEntries
         )}
+
+        ${concatStrings (
+          mapAttrsToList (n: v: ''
+            ${pkgs.coreutils}/bin/install -Dp "${v}" "${efiSysMountPoint}/"${escapeShellArg n}
+          '') cfg.extraEfiDrivers
+        )}
       '';
     };
   };
@@ -401,6 +407,19 @@ in
       '';
     };
 
+    extraEfiDrivers = mkOption {
+      type = types.attrsOf types.path;
+      default = { };
+      example = literalExpression ''
+        { "ext4_x64.efi" = "''${pkgs.refind}/share/refind/drivers_x64/ext4_x64.efi"; }
+      '';
+      description = ''
+        A set of EFI drivers to be copied to {file}`$ESP/EFI/systemd/drivers`.
+        Each attribute name denotes the destination file name, while the
+        corresponding attribute value specifies the source file.
+      '';
+    };
+
     graceful = mkOption {
       default = false;
 
