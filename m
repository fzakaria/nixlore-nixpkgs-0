From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.duckdb-ffi: add duckdb C++ libs as a dependency
Date: Wed, 25 Mar 2026 21:16:04 +0000
Message-ID: <503508.patch.f53bd5a63e87@nixpkgs.nixlore.dev>
In-Reply-To: <503508@nixpkgs.nixlore.dev>
References: <503508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503508/commits/f53bd5a63e87b01984a8bd1f86f75ae23f786832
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
index 221b4d2e30ef..055c7b600dcd 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2225,6 +2225,15 @@ builtins.intersectAttrs super {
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
 
