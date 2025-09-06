From: "Franz Bettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vapor: fix final with lib usage in maintainers
Date: Sat, 06 Sep 2025 00:33:59 +0000
Message-ID: <440549.patch.9f2dc059d80e@nixpkgs.nixlore.dev>
In-Reply-To: <440549@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549/commits/9f2dc059d80ecaaf1b63f9fb0de42b68d4908edb
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove last remaining 'with lib.maintainers' usage to fully comply
with the 'no with lib' guideline from review feedback.

This should resolve the treefmt lint failure.

Addresses: https://github.com/NixOS/nixpkgs/pull/440549#discussion_r2328363810
---
 pkgs/by-name/va/vapor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
index 8c523db82105..8b62ab893aac 100644
--- a/pkgs/by-name/va/vapor/package.nix
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://vapor.codes";
     changelog = "https://github.com/vapor/vapor/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fbettag ];
+    maintainers = [ lib.maintainers.fbettag ];
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
 })
