From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-cim: remove darwin from meta.platforms
Date: Fri, 08 May 2026 02:50:15 +0000
Message-ID: <517897.patch.2f8ab4d83d6b@nixpkgs.nixlore.dev>
In-Reply-To: <517897@nixpkgs.nixlore.dev>
References: <517897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517897/commits/2f8ab4d83d6be4cad77686381f78c620042d1972
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failure: https://hydra.nixos.org/build/326979679

aarch64-darwin was already a known problem.
---
 pkgs/by-name/gn/gnu-cim/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnu-cim/package.nix b/pkgs/by-name/gn/gnu-cim/package.nix
index a2b81433c18f..e70d907538ed 100644
--- a/pkgs/by-name/gn/gnu-cim/package.nix
+++ b/pkgs/by-name/gn/gnu-cim/package.nix
@@ -44,8 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.gnu.org/software/cim/";
     license = lib.licenses.gpl2;
-    platforms = lib.platforms.all;
-    badPlatforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ pbsds ];
   };
 })
