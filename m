From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] nixos/luksroot: Remove 'with lib'
Date: Mon, 19 Oct 2026 04:21:11 +0000
Message-ID: <575840.patch.90584f3b0349@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/90584f3b03494ecc8c1126b3e2d9d74dc7a9763b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index aa8c7bdfcdbd..881311e24227 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -7,9 +7,30 @@
   ...
 }:
 
-with lib;
-
 let
+  inherit (lib)
+    mkOptionDefault
+    optionalString
+    optional
+    filterAttrs
+    optionals
+    mkRemovedOptionModule
+    mkOption
+    types
+    mkIf
+    any
+    attrValues
+    versionAtLeast
+    all
+    concatMapStringsSep
+    concatStrings
+    mapAttrsToList
+    hasAttr
+    mkMerge
+    mapAttrs'
+    nameValuePair
+    ;
+
   luks = config.boot.initrd.luks;
   clevis = config.boot.initrd.clevis;
   systemd = config.boot.initrd.systemd;
