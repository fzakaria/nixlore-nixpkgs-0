From: "Allen Du" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] haskellPackages.ghc-typelits-extra: disable testing
Date: Sun, 17 May 2026 14:03:38 +0000
Message-ID: <521260.patch.039e7d4321a6@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/039e7d4321a61a30567f071de51c607715a21109
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tasty tests self-reference built typelits-extra package as a GHC module,
which doesn't work in Nix
---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d34e419335c3..e9719c02d712 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1023,6 +1023,11 @@ builtins.intersectAttrs super {
   # https://github.com/plow-technologies/servant-streaming/issues/12
   servant-streaming-server = dontCheck super.servant-streaming-server;
 
+  # testsuite (namely Tasty tests) uses built package as a GHC plugin
+  # which does not work on Nix
+  # since the path hasn't been established yet
+  ghc-typelits-extra = dontCheck super.ghc-typelits-extra;
+
   reanimate = overrideCabal (drv: {
     buildTools = (drv.buildTools or [ ]) ++ [
       # needed for testsuite
