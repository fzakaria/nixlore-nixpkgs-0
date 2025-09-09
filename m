From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc902Binary.apply-refact: fix the eval
Date: Tue, 09 Sep 2025 19:54:09 +0000
Message-ID: <441567.patch.c870e15f67e2@nixpkgs.nixlore.dev>
In-Reply-To: <441567@nixpkgs.nixlore.dev>
References: <441567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441567/commits/c870e15f67e2e34ffb954196c0fbee03205d185d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $nix build --no-link -f. haskell.packages.ghc902Binary.apply-refact
    error: attribute 'apply-refact_0_9_3_0' missing
       at pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix:175:18:
          174|
          175|   apply-refact = self.apply-refact_0_9_3_0;
             |                  ^
          176|
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index ab90e94de5ca..549523c2ff66 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -172,8 +172,6 @@ self: super: {
 
   retrie = dontCheck self.retrie_1_1_0_0;
 
-  apply-refact = self.apply-refact_0_9_3_0;
-
   # Needs OneTuple for ghc < 9.2
   binary-orphans = addBuildDepends [ self.OneTuple ] super.binary-orphans;
 
