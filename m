From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] nixos/tests/ec2-image: add a perlless erofs variant
Date: Thu, 19 Nov 2026 21:21:51 +0000
Message-ID: <590611.patch.7e47b9eb77aa@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/7e47b9eb77aa7193a004822ff563a26ce67b9b2a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/tests/all-tests.nix |  7 +++++++
 nixos/tests/ec2-image.nix | 10 +++++++---
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0f2f5fb2b343..959b706b6f24 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -633,6 +633,13 @@ in
     imports = [ ./ec2-image.nix ];
     _module.args.store = "erofs-overlay";
   };
+  ec2-image-erofs-perlless = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      store = "erofs";
+      perlless = true;
+    };
+  };
   ec2-image-store-compression = pkgs.callPackage ./ec2-image-store-compression.nix { };
   ec2-image-systemd-boot = runTest {
     imports = [ ./ec2-image.nix ];
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index e060c33bd591..b67e0714f71f 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -11,6 +11,7 @@
   withNix,
   espSize,
   firmware,
+  perlless,
   ...
 }:
 
@@ -79,14 +80,15 @@ let
 
           nixpkgs.pkgs = pkgs;
         }
-      ];
+      ]
+      ++ lib.optional perlless ../modules/profiles/perlless.nix;
     }).config;
 
   image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.fileName}";
 
   # Hashing the store takes a while, so cover each store layout once.
   verifyFlags = lib.optionalString (
-    espSize == null && (bootMode == "uefi" || store != "root")
+    espSize == null && !perlless && (bootMode == "uefi" || store != "root")
   ) " --check-contents";
 
   # Without OVMF, QEMU boots with SeaBIOS.
@@ -119,6 +121,7 @@ in
   _module.args.withNix = lib.mkDefault true;
   _module.args.espSize = lib.mkDefault null;
   _module.args.firmware = lib.mkDefault "uefi";
+  _module.args.perlless = lib.mkDefault false;
 
   name =
     "ec2-image"
@@ -126,7 +129,8 @@ in
     + lib.optionalString (store != "root") "-${store}"
     + lib.optionalString (!withNix) "-nonix"
     + lib.optionalString (espSize != null) "-esp-${lib.toLower espSize}"
-    + lib.optionalString (firmware == "bios") "-bios";
+    + lib.optionalString (firmware == "bios") "-bios"
+    + lib.optionalString perlless "-perlless";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
