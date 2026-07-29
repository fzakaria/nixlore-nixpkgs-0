From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uki: allow deviceTree to be excluded from UKI
Date: Wed, 29 Jul 2026 03:02:40 +0000
Message-ID: <546939.patch.f76797e02a8f@nixpkgs.nixlore.dev>
In-Reply-To: <546939@nixpkgs.nixlore.dev>
References: <546939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546939/commits/f76797e02a8ff64ca7da9c7444934345b527b89e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting `hardware.deviceTree.name` and `.enable`, a DeviceTree
section is added to UKI. This is nice default behavior for arm64
systems. When `hardware.deviceTree.package` plumbs into UEFI firmware
(e.g. u-boot), the UKI replaces the UEFI-supplied DTB. Besides bloating
the UKI, this has the side-effect of preventing UEFI firmware from
making modifications to the devicetree.

Filter out null boot.uki.settings values so that a NixOS configuration
can set `boot.uki.settings.UKI.DeviceTree = null;` to remove the default
behavior of packing the dtb into the UKI.

(cherry picked from commit e949e860013c5d50ce64483226e1019e2e11ccb8)
---
 nixos/modules/system/boot/uki.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
index fa12c63b751a..104908a33732 100644
--- a/nixos/modules/system/boot/uki.nix
+++ b/nixos/modules/system/boot/uki.nix
@@ -12,6 +12,8 @@ let
   inherit (pkgs.stdenv.hostPlatform) efiArch;
 
   format = pkgs.formats.ini { };
+
+  ukiSettings = lib.filterAttrsRecursive (_: v: v != null) cfg.settings;
 in
 
 {
@@ -94,7 +96,7 @@ in
           };
     };
 
-    boot.uki.configFile = lib.mkOptionDefault (format.generate "ukify.conf" cfg.settings);
+    boot.uki.configFile = lib.mkOptionDefault (format.generate "ukify.conf" ukiSettings);
 
     system.boot.loader.ukiFile =
       let
