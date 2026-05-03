From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prisma-engine_7: fix `meta.mainProgram`
Date: Sun, 03 May 2026 19:41:17 +0000
Message-ID: <516204.patch.0b6da52a2e10@nixpkgs.nixlore.dev>
In-Reply-To: <516204@nixpkgs.nixlore.dev>
References: <516204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516204/commits/0b6da52a2e10c7a0ee0ee026e86be158540408d9
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the attribute meta.mainProgram was set to `prisma`, while the derivation
only builds a single binary `schema-engine`
---
 pkgs/by-name/pr/prisma-engines_7/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
index 080ac1480b77..34123b6c3b84 100644
--- a/pkgs/by-name/pr/prisma-engines_7/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_7/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://www.prisma.io/";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    mainProgram = "prisma";
+    mainProgram = "schema-engine";
     maintainers = with lib.maintainers; [
       aqrln
     ];
