From: "fmeef" <gnu3ra@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbladerf: fix build on Darwin
Date: Sun, 02 Nov 2025 03:40:50 +0000
Message-ID: <457704.patch.dbfa4e29b6eb@nixpkgs.nixlore.dev>
In-Reply-To: <457704@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704/commits/dbfa4e29b6eb858c72b37bcb7ac2e7d494099d92
X-GitHub-Login: fmeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbladeRF/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libbladeRF/package.nix b/pkgs/by-name/li/libbladeRF/package.nix
index 4ae2c179ad30..c1c6af08ebb3 100644
--- a/pkgs/by-name/li/libbladeRF/package.nix
+++ b/pkgs/by-name/li/libbladeRF/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
   ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable -Wno-error=tautological-overlap-compare";
   };
 
   hardeningDisable = [ "fortify" ];
