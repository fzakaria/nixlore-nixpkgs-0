From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] haskellPackages.doctest: work around bogus revision
Date: Sat, 21 Nov 2026 12:31:31 +0000
Message-ID: <591265.patch.fe042d6449ef@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/fe042d6449efee0d5a9c1a9a74f8b6ee82f94091
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This revision was intended to allow GHC 10.1, but accidentally
introduced an <9.10.2 upper bound on the test suite.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 20dbe9c4b061..3adaaca988f5 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2325,6 +2325,10 @@ builtins.intersectAttrs super {
       "--skip=/Cabal.Paths/paths"
       "--skip=/Cabal.ReplOptions" # >= 0.23
     ];
+
+    # https://github.com/sol/doctest/issues/494
+    editedCabalFile = null;
+    revision = null;
   }) super.doctest;
 
   # tracked upstream: https://github.com/snapframework/openssl-streams/pull/11
