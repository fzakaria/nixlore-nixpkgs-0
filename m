From: "kashw2" <15855440+kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] vectorcraft: fix update check patch for 0.25.1
Date: Sun, 06 Dec 2026 17:29:20 +0000
Message-ID: <598381.patch.bdaf5b280b20@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/bdaf5b280b20d5356f60174fb5ba23eae36b8c50
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcraft/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
index b2d56303e340..971371157ea2 100644
--- a/pkgs/by-name/ve/vectorcraft/package.nix
+++ b/pkgs/by-name/ve/vectorcraft/package.nix
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
     substituteInPlace apps/vectorcraft/src/main.rs \
-      --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
+      --replace-fail 'app.set_startup_update_check(!nightly);' 'app.set_startup_update_check(false);'
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
