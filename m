From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskell.packages.ghc914.mono-traversable: disable test suite
Date: Wed, 25 Feb 2026 11:48:08 +0000
Message-ID: <493994.patch.dc991a10d211@nixpkgs.nixlore.dev>
In-Reply-To: <493994@nixpkgs.nixlore.dev>
References: <493994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493994/commits/dc991a10d211398f1f062abfb05ec9bfecaff72e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to go wrong with type inference. The test suite passes
fine if fixed, so let's disable it until upstream responds.
---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 96ab4639e6d6..e3ccdf381d5f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -124,4 +124,7 @@ with haskellLib;
   #
   # Test suite issues
   #
+
+  # Fails to compile with GHC 9.14 https://github.com/snoyberg/mono-traversable/pull/261
+  mono-traversable = dontCheck super.mono-traversable;
 }
