From: "Nathaniel Wesley Filardo" <nwfilardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: plumb crossOverlays through to nixpkgs
Date: Wed, 04 Feb 2026 19:34:37 +0000
Message-ID: <487025.patch.0019acd43c5f@nixpkgs.nixlore.dev>
In-Reply-To: <487025@nixpkgs.nixlore.dev>
References: <487025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487025/commits/0019acd43c5f720cf1ef172d3e4c2fe32bb0a17a
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index dcb05e349197..3e1d4a76e2ac 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -90,7 +90,7 @@ let
       in
       import ../../.. (
         {
-          inherit (cfg) config overlays;
+          inherit (cfg) config crossOverlays overlays;
         }
         // systemArgs
       )
@@ -98,6 +98,7 @@ let
       import ../../.. {
         inherit (cfg)
           config
+          crossOverlays
           overlays
           localSystem
           crossSystem
@@ -174,6 +175,12 @@ in
       '';
     };
 
+    crossOverlays = lib.mkOption {
+      default = [ ];
+      description = "Like overlays, but applied only in cross-compilation";
+      type = lib.types.listOf overlayType;
+    };
+
     overlays = lib.mkOption {
       default = [ ];
       example = lib.literalExpression ''
