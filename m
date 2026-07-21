From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "sketchybar: fix darwin build"
Date: Tue, 21 Jul 2026 02:28:43 +0000
Message-ID: <544049.patch.85d32c6e5f70@nixpkgs.nixlore.dev>
In-Reply-To: <544049@nixpkgs.nixlore.dev>
References: <544049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544049/commits/85d32c6e5f70c9fa243b2578731d5bf082e7de62
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 174bd66b7677fa2dae76e6c3c4047125f5f35bb5.
---
 pkgs/by-name/sk/sketchybar/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/sk/sketchybar/package.nix b/pkgs/by-name/sk/sketchybar/package.nix
index 139b02922412..df0ae0a33d14 100644
--- a/pkgs/by-name/sk/sketchybar/package.nix
+++ b/pkgs/by-name/sk/sketchybar/package.nix
@@ -5,7 +5,6 @@
   nix-update-script,
   apple-sdk_15,
   versionCheckHook,
-  llvmPackages,
 }:
 
 let
@@ -22,20 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5tyc/yYzdV/3JTtujuj7le/14XkC7TlN/nZg7tOZsNg=";
   };
 
-  nativeBuildInputs = [
-    # TODO: Remove once #536365 reaches this branch
-    llvmPackages.lld
-  ];
-
   buildInputs = [
     apple-sdk_15
   ];
 
   makeFlags = [ "arm64" ];
 
-  # TODO: Remove once #536365 reaches this branch
-  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
-
   installPhase = ''
     runHook preInstall
 
