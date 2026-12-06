From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/53] libimagequant: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:27 +0000
Message-ID: <598188.patch.d35aef3065dd@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/d35aef3065dd6c8ff8b2bca143dbb911e2892970
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimagequant/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libimagequant/package.nix b/pkgs/by-name/li/libimagequant/package.nix
index 6c0b0c7ae95e..8a534712b38b 100644
--- a/pkgs/by-name/li/libimagequant/package.nix
+++ b/pkgs/by-name/li/libimagequant/package.nix
@@ -11,6 +11,7 @@
   testers,
   vips,
   libimagequant,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -59,6 +60,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     };
   };
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     homepage = "https://pngquant.org/lib/";
     description = "Image quantization library";
