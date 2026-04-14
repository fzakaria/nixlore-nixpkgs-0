From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-cim: mark x86_64-darwin broken
Date: Tue, 14 Apr 2026 17:54:00 +0000
Message-ID: <510037.patch.5b90ccfdb4e7@nixpkgs.nixlore.dev>
In-Reply-To: <510037@nixpkgs.nixlore.dev>
References: <510037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510037/commits/5b90ccfdb4e7dc2d9cc2485716f5e196c757fe07
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/324471777
---
 pkgs/by-name/gn/gnu-cim/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnu-cim/package.nix b/pkgs/by-name/gn/gnu-cim/package.nix
index a2b81433c18f..ff57f402c493 100644
--- a/pkgs/by-name/gn/gnu-cim/package.nix
+++ b/pkgs/by-name/gn/gnu-cim/package.nix
@@ -45,7 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/cim/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
-    badPlatforms = [ "aarch64-darwin" ];
+    badPlatforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
     maintainers = with lib.maintainers; [ pbsds ];
   };
 })
