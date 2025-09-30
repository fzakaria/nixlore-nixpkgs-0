From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/61] nchat: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:23 +0000
Message-ID: <447364.patch.d068cfff50fc@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/d068cfff50fcb0833879d1d75e6380397685a216
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nchat/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
index 8ee45785f8cd..8f544f0d79a5 100644
--- a/pkgs/by-name/nc/nchat/package.nix
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -13,7 +13,6 @@
   gperf,
   nix-update-script,
   withWhatsApp ? true,
-  apple-sdk_12,
 }:
 
 let
@@ -88,10 +87,6 @@ stdenv.mkDerivation rec {
     readline
     sqlite
     zlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # For SecTrustCopyCertificateChain, see https://github.com/NixOS/nixpkgs/pull/445063#pullrequestreview-3261846621
-    apple-sdk_12
   ];
 
   cmakeFlags = [
