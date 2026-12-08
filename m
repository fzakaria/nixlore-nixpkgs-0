From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.jwt: run the test suite
Date: Tue, 08 Dec 2026 13:04:24 +0000
Message-ID: <599234.patch.8c5644e3419d@nixpkgs.nixlore.dev>
In-Reply-To: <599234@nixpkgs.nixlore.dev>
References: <599234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599234/commits/8c5644e3419d11c002bb9301f35eb3646beeb75d
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b54e9fdde446..798763e06e76 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1198,7 +1198,7 @@ with haskellLib;
   # https://github.com/theam/require/pull/31
   require = doJailbreak super.require;
 
-  # 2022-03-19: Testsuite is failing: https://github.com/puffnfresh/haskell-jwt/issues/2
+  # doctests runs cabal, which isn't available in the build
   jwt =
     lib.pipe
       (super.jwt.override {
@@ -1208,7 +1208,7 @@ with haskellLib;
         x509-store = self.crypton-x509-store;
       })
       [
-        dontCheck
+        (overrideCabal { testTargets = [ "testsuite" ]; })
         (appendPatch (fetchpatch {
           name = "jwt-cryptostore-0.6.patch";
           url = "https://github.com/puffnfresh/haskell-jwt/commit/5da5810a7fb8c45a3d0d275969282a0392d55969.patch";
