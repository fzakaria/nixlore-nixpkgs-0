From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/stage-1: use inherit instead of broad with
Date: Fri, 05 Jun 2026 20:23:29 +0000
Message-ID: <528563.patch.277dee7b0c93@nixpkgs.nixlore.dev>
In-Reply-To: <528563@nixpkgs.nixlore.dev>
References: <528563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528563/commits/277dee7b0c93ea132652e58125aa7745d0d0eb6e
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with lib; at the top of the file brings in the full lexical scope of lib.
which has performance implications on eval time
---
 nixos/modules/system/boot/stage-1.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 08ab6bec05a1..46c1b2e3d7e1 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -11,11 +11,28 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
-
+  inherit (lib)
+    all
+    any
+    attrValues
+    concatMap
+    concatMapStringsSep
+    concatStringsSep
+    filter
+    filterAttrs
+    getBin
+    hasPrefix
+    hasSuffix
+    literalExpression
+    literalMD
+    mapAttrsToList
+    mkIf
+    mkMerge
+    mkOption
+    optionalString
+    types
+    ;
   udev = config.systemd.package;
 
   kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
