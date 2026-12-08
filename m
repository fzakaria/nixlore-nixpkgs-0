From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.jwt: fix build with cryptostore 0.6
Date: Tue, 08 Dec 2026 13:04:23 +0000
Message-ID: <599234.patch.03c83b0ef9d2@nixpkgs.nixlore.dev>
In-Reply-To: <599234@nixpkgs.nixlore.dev>
References: <599234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599234/commits/03c83b0ef9d2154d8cbe9b5e26ceca8ebc559880
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix  | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2412413736ba..b54e9fdde446 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1199,7 +1199,25 @@ with haskellLib;
   require = doJailbreak super.require;
 
   # 2022-03-19: Testsuite is failing: https://github.com/puffnfresh/haskell-jwt/issues/2
-  jwt = dontCheck super.jwt;
+  jwt =
+    lib.pipe
+      (super.jwt.override {
+        cryptonite = self.crypton;
+        memory = self.ram;
+        x509 = self.crypton-x509;
+        x509-store = self.crypton-x509-store;
+      })
+      [
+        dontCheck
+        (appendPatch (fetchpatch {
+          name = "jwt-cryptostore-0.6.patch";
+          url = "https://github.com/puffnfresh/haskell-jwt/commit/5da5810a7fb8c45a3d0d275969282a0392d55969.patch";
+          includes = [ "jwt.cabal" ];
+          hash = "sha256-TyHW71AZuqrAiitNWdsxsfpQdVH6//JWe9ASajJmkFI=";
+        }))
+        (enableCabalFlag "use_crypton")
+        (enableCabalFlag "use_ram")
+      ];
 
   # 2024-03-10: Getting the test suite to run requires a correctly crafted GHC_ENVIRONMENT variable.
   graphql-client = dontCheck super.graphql-client;
