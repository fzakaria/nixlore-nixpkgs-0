From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: add package override config
Date: Mon, 24 Aug 2026 18:03:33 +0000
Message-ID: <556141.patch.56a41a31b44e@nixpkgs.nixlore.dev>
In-Reply-To: <556141@nixpkgs.nixlore.dev>
References: <556141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556141/commits/56a41a31b44e80772463f44673061096ef4e8e00
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot.nix | 26 ++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 31590bb1101b..b10ee98a53d9 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -45,7 +45,7 @@ let
 
       inherit (pkgs) python3;
 
-      systemd = config.systemd.package;
+      systemd = cfg.package;
 
       nix = config.nix.package.out;
 
@@ -176,6 +176,30 @@ in
       '';
     };
 
+    package = mkOption {
+      type = types.package;
+      example = literalExpression ''
+        (pkgs.systemdMinimal.override {
+          withEfi = true;
+          withBootloader = true;
+        }).overrideAttrs
+          (old: {
+            # change the colors of the bootloader
+            mesonFlags = (old.mesonFlags or [ ]) ++ [
+              "-Defi-color-normal=black,lightgray"
+              "-Defi-color-entry=black,lightgray"
+              "-Defi-color-highlight=green,lightgray"
+              "-Defi-color-edit=black,lightgray"
+            ];
+          })
+      '';
+      default = config.systemd.package;
+      defaultText = literalExpression "config.systemd.package";
+      description = ''
+        The systemd package to use containing the systemd-boot (formerly gummiboot) EFI boot manager.
+      '';
+    };
+
     sortKey = mkOption {
       default = "nixos";
       type = types.str;
