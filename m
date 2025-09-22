From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.yaml: fix for znver3
Date: Mon, 22 Sep 2025 14:02:00 +0000
Message-ID: <445231.patch.6eb4f9c7faf1@nixpkgs.nixlore.dev>
In-Reply-To: <445231@nixpkgs.nixlore.dev>
References: <445231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445231/commits/6eb4f9c7faf1cae4dd0b97c0ed5e61f5e48030f8
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 88fe314bdffc..5e68bb80d4eb 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -859,7 +859,6 @@ builtins.intersectAttrs super {
   # https://github.com/snoyberg/yaml/issues/194
   yaml = lib.pipe super.yaml [
     (disableCabalFlag "no-exe")
-    enableSeparateBinOutput
     (addBuildDepend self.optparse-applicative)
   ];
 
