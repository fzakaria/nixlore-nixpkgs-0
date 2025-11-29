From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] top-level/release-haskell.nix: stop redundantly git-annex w/ 9.10
Date: Sat, 29 Nov 2025 12:53:57 +0000
Message-ID: <466256.patch.63de38350b3f@nixpkgs.nixlore.dev>
In-Reply-To: <466256@nixpkgs.nixlore.dev>
References: <466256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466256/commits/63de38350b3f52b67dc218971f889852ee3e0218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b44e0471746186700366d6da8765def2cecf8518)
---
 pkgs/top-level/release-haskell.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index f803f7f47dc3..ef7ec29175cf 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -548,9 +548,8 @@ let
       cabal2nix-unstable = released;
       funcmp = released;
       git-annex = [
-        # for 9.10, test that using filepath (instead of filepath-bytestring) works.
-        compilerNames.ghc9102
-        compilerNames.ghc9103
+        # test that -f-OsPath still works correctly
+        compilerNames.ghc984
       ];
       haskell-language-server = released;
       hoogle = released;
