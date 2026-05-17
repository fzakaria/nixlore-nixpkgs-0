From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] haskell.packages.ghc910.cabal-add: disable test-suite
Date: Sun, 17 May 2026 14:04:19 +0000
Message-ID: <521260.patch.37ecebb9e415@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/37ecebb9e415f9fa922aee97802c5c3cacca7628
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 1cf01e82fc25..4e6a58a795f0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -101,4 +101,7 @@ in
       refact = null;
     }
   );
+
+  # test-suite uses MultilineStrings, which is only available in GHC 9.12+
+  cabal-add = dontCheck super.cabal-add;
 }
