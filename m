From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmputil: use finalAttrs
Date: Thu, 26 Nov 2026 15:22:15 +0000
Message-ID: <593685.patch.dc329d28dfbf@nixpkgs.nixlore.dev>
In-Reply-To: <593685@nixpkgs.nixlore.dev>
References: <593685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593685/commits/dc329d28dfbf6aa34731a05301816d33b5d4735f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmputil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
index 1fc4cf17e019..09c2dca621ae 100644
--- a/pkgs/by-name/bm/bmputil/package.nix
+++ b/pkgs/by-name/bm/bmputil/package.nix
@@ -11,14 +11,14 @@
   oniguruma,
   udev,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bmputil";
   version = "1.2.0";
 
   src = fetchFromCodeberg {
     owner = "blackmagic-debug";
     repo = "bmputil";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WX26rDFLWtEG/BvVwPjsY3X1ebvNseEpdgJRGMynyBo=";
   };
 
@@ -57,4 +57,4 @@ rustPlatform.buildRustPackage rec {
       lib.maintainers.karstx
     ];
   };
-}
+})
