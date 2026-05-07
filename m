From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: add enableRelease arg
Date: Thu, 07 May 2026 11:09:50 +0000
Message-ID: <517632.patch.003674044b13@nixpkgs.nixlore.dev>
In-Reply-To: <517632@nixpkgs.nixlore.dev>
References: <517632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517632/commits/003674044b13db80f37ffe59427b5592d0718a8f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows building m1n1 with RELEASE=0.
---
 pkgs/by-name/m1/m1n1/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index ba9320acbde9..a986dca4966c 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -9,6 +9,7 @@
   nixos-icons,
   buildPackages,
   customLogo ? "${nixos-icons}/share/icons/hicolor/256x256/apps/nix-snowflake.png",
+  enableRelease ? true,
 }:
 
 let
@@ -66,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "ARCH=${stdenv.cc.targetPrefix}"
-    "RELEASE=1"
+    "RELEASE=${if enableRelease then "1" else "0"}"
     "CHAINLOADING=1"
   ]
   ++ lib.optional (customLogo != null) "LOGO=custom";
