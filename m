From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/51] top-level/release-haskell.nix: stop redundantly git-annex w/ 9.10
Date: Tue, 11 Nov 2025 10:00:08 +0000
Message-ID: <460624.patch.b44e04717461@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624/commits/b44e0471746186700366d6da8765def2cecf8518
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
