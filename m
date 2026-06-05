From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/kernel: use inherit instead of broad with
Date: Fri, 05 Jun 2026 20:23:25 +0000
Message-ID: <528563.patch.414d51d31509@nixpkgs.nixlore.dev>
In-Reply-To: <528563@nixpkgs.nixlore.dev>
References: <528563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528563/commits/414d51d31509aff1e17eda1ec6468dbf6c57af1f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with lib; at the top of the file brings in the full lexical scope of lib.
which has performance implications on eval time
---
 nixos/modules/system/boot/kernel.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 6a9ec9571391..0dfb98b5b4c9 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -4,10 +4,20 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
+  inherit (lib)
+    concatStringsSep
+    literalExpression
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkRemovedOptionModule
+    optionals
+    optionalString
+    types
+    ;
 
   inherit (config.boot) kernelPatches;
   inherit (config.boot.kernel) features randstructSeed;
