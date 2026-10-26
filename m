From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cabal-gild: Remove overrideAttrs
Date: Mon, 26 Oct 2026 14:56:26 +0000
Message-ID: <579257.patch.a60ec641bfd8@nixpkgs.nixlore.dev>
In-Reply-To: <579257@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257/commits/a60ec641bfd8c788085ab9ecc17d7640eaa6f3d0
X-GitHub-Login: tfausak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56d6d60e62c1..94a3a47e0420 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3549,10 +3549,7 @@ with pkgs;
 
   hscolour = haskell.lib.compose.justStaticExecutables haskellPackages.hscolour;
 
-  cabal-gild = (haskell.lib.compose.justStaticExecutables haskellPackages.cabal-gild).overrideAttrs {
-    strictDeps = true;
-    __structuredAttrs = true;
-  };
+  cabal-gild = haskell.lib.compose.justStaticExecutables haskellPackages.cabal-gild;
 
   cabal-install = haskell.lib.compose.justStaticExecutables haskellPackages.cabal-install;
 
