From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uki: allow deviceTree to be excluded from UKI
Date: Tue, 28 Jul 2026 20:21:34 +0000
Message-ID: <546814.patch.e949e860013c@nixpkgs.nixlore.dev>
In-Reply-To: <546814@nixpkgs.nixlore.dev>
References: <546814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546814/commits/e949e860013c5d50ce64483226e1019e2e11ccb8
X-GitHub-Login: elliotberman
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
---
 nixos/modules/system/boot/uki.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
index a33822a9ba37..79f7a909dc36 100644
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
