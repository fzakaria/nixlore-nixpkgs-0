From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] haskellPackages.duckdb-ffi: add duckdb C++ libs as a dependency
Date: Fri, 27 Mar 2026 15:39:54 +0000
Message-ID: <504135.patch.48b553e85485@nixpkgs.nixlore.dev>
In-Reply-To: <504135@nixpkgs.nixlore.dev>
References: <504135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504135/commits/48b553e854857a2b056ba05f77a15b06e7aaf9c2
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the old Setup.hs in https://github.com/Tritlo/duckdb-haskell/issues/2
used to do this, but that approach was not compatible with Nix
---
 pkgs/development/haskell-modules/configuration-nix.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8c596d8e66bb..87105f248e0e 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2178,6 +2178,15 @@ builtins.intersectAttrs super {
         }
       );
 
+  duckdb-ffi = overrideCabal (drv: {
+    librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [ pkgs.duckdb ];
+
+    configureFlags = (drv.configureFlags or [ ]) ++ [
+      "--extra-include-dirs=${lib.getDev pkgs.duckdb}/include"
+      "--extra-lib-dirs=${pkgs.duckdb}/lib"
+    ];
+  }) super.duckdb-ffi;
+
   # Upper bounds of text and bytestring too strict: https://github.com/zsedem/haskell-cpython/pull/24
   cpython = doJailbreak super.cpython;
 
