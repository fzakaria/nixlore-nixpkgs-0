From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] haskell.packages.ghc91*.haskell-language-server: drop old override
Date: Mon, 28 Jul 2025 23:02:03 +0000
Message-ID: <429212.patch.b19a8dce2d3a@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/b19a8dce2d3a987c33cb748010b65a99c0d7496e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the package description is generated with GHC 9.10 in mind now,
these dependencies and their corresponding plugins are disabled by
default.

Note that we still need to re-enable them for older (and newer) GHCs
that support them.
---
 .../haskell-modules/configuration-ghc-9.10.x.nix          | 8 --------
 .../haskell-modules/configuration-ghc-9.12.x.nix          | 5 -----
 2 files changed, 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 0d361dcb803a..04c08a23ae4a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -103,12 +103,4 @@ in
   fsnotify = dontCheck super.fsnotify; # https://github.com/haskell-fswatch/hfsnotify/issues/115
   hinotify = pkgs.haskell.lib.dontCheck super.hinotify; # https://github.com/kolmodin/hinotify/issues/38
   monad-dijkstra = dontCheck super.monad-dijkstra; # needs hlint 3.10
-
-  haskell-language-server = super.haskell-language-server.override {
-    floskell = null;
-    retrie = null;
-    hlint = null;
-    apply-refact = null;
-  };
-
 }
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 63162d068237..aa54524686df 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -172,11 +172,6 @@ with haskellLib;
     ];
   }) (dontCheck (doJailbreak super.doctest-parallel)); # Cabal >=2.4 && <3.13
 
-  haskell-language-server = super.haskell-language-server.override {
-    floskell = null;
-    retrie = null;
-  };
-
   # Allow Cabal 3.14
   hpack = doDistribute self.hpack_0_38_1;
 }
