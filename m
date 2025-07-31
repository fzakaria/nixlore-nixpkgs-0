From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] haskellPackages.system-filepath: disable chell-quickcheck test suite
Date: Thu, 31 Jul 2025 10:48:22 +0000
Message-ID: <429810.patch.4fd88c333935@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/4fd88c333935d715b6a6823654885839ba99369d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chell-quickcheck can't be built with QuickCheck >= 2.15 unfortunately,
something we should look into in the future.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index be1735331bc2..3712afc88fe1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1821,6 +1821,10 @@ with haskellLib;
         }) super.optparse-applicative
       );
 
+  # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet
+  # https://github.com/typeclasses/chell/issues/5
+  system-filepath = dontCheck super.system-filepath;
+
   # Tests rely on `Int` being 64-bit: https://github.com/hspec/hspec/issues/431.
   # Also, we need QuickCheck-2.14.x to build the test suite, which isn't easy in LTS-16.x.
   # So let's not go there and just disable the tests altogether.
