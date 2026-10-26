From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] spade: use python helper variables instead of hardcoding paths
Date: Mon, 26 Oct 2026 15:23:25 +0000
Message-ID: <579272.patch.2d8dfa4660e6@nixpkgs.nixlore.dev>
In-Reply-To: <579272@nixpkgs.nixlore.dev>
References: <579272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579272/commits/2d8dfa4660e62d124ebeb30c3069b5bea5fb18cd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spade/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index f788ab848ecb..1c5a5cd67404 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     python314
   ];
-  env.NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-L${python314}/lib/python3.14/config-3.14-darwin -lpython3.14";
+  env.NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-L${python314}/lib/${python314.libPrefix}/config-${python314.pythonVersion}-darwin -lpython${python314.pythonVersion}";
 
   cargoBuildFlags = [
     "--workspace"
