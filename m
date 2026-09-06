From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dwl: add patches input
Date: Sun, 06 Sep 2026 05:27:35 +0000
Message-ID: <560426.patch.3f458184f883@nixpkgs.nixlore.dev>
In-Reply-To: <560426@nixpkgs.nixlore.dev>
References: <560426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560426/commits/3f458184f88301189071f380260b1c8ccb9c2d58
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwl/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
index af2ab218cb93..f3e5ac5a07f3 100644
--- a/pkgs/by-name/dw/dwl/package.nix
+++ b/pkgs/by-name/dw/dwl/package.nix
@@ -22,6 +22,7 @@
   enableXWayland ? true,
   # Configurable options
   configH ? null,
+  patches ? [ ],
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-PYBOi/A9n1611XBEaZW9PolSfjwe1KWoI2VbVrS2s0Q=";
   };
 
+  inherit patches;
+
   postPatch =
     let
       configFile =
@@ -121,4 +124,3 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "dwl";
   };
 })
-# TODO: custom patches from upstream website
