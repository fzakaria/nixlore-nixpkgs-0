From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.haskell-language-server: patch ormolu bound to build with 9.14
Date: Thu, 17 Sep 2026 14:10:00 +0000
Message-ID: <564220.patch.3cbcbea6a1ad@nixpkgs.nixlore.dev>
In-Reply-To: <564220@nixpkgs.nixlore.dev>
References: <564220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564220/commits/3cbcbea6a1adacc25d802b6059d89cdc5211fb5d
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8f12988e2708..324275e2e4f6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -259,7 +259,17 @@ with haskellLib;
             })
           ] super.fourmolu;
 
-          haskell-language-server = dontCheck super.haskell-language-server;
+          haskell-language-server = lib.pipe super.haskell-language-server [
+            dontCheck
+            (appendPatch (
+              pkgs.fetchpatch {
+                # https://github.com/haskell/haskell-language-server/pull/5093 krank:ignore-line
+                name = "bump-ormolu-bound.patch";
+                url = "https://github.com/haskell/haskell-language-server/commit/cc51a0458cbfcf1e7d5524bde26e84a1f09b5fc1.patch";
+                hash = "sha256-Eo6UBCgJMNVayVqJkA1J9/4eNQr16xiVPFVy3iFZhbU";
+              }
+            ))
+          ];
         }
       )
     )
