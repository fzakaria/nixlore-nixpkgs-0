From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.text-zipper: add hspec-discover
Date: Sun, 12 Apr 2026 20:45:35 +0000
Message-ID: <509371.patch.a8aa19d00440@nixpkgs.nixlore.dev>
In-Reply-To: <509371@nixpkgs.nixlore.dev>
References: <509371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509371/commits/a8aa19d00440612c6ba4857b7b40b03bb9f6a912
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes "ghc-9.10.3: Haskell pre-processor: could not execute: hspec-discover"
when strictDeps is enabled.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d35cb985c947..4a08e51644ff 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -571,6 +571,9 @@ builtins.intersectAttrs super {
   # Package does not declare tool dependency hspec-discover
   unliftio = addTestToolDepends [ self.hspec-discover ] super.unliftio;
 
+  # Package does not declare tool dependency hspec-discover
+  text-zipper = addTestToolDepends [ self.hspec-discover ] super.text-zipper;
+
   # Package does not declare tool dependency hspec-discover
   word8 = addTestToolDepends [ self.hspec-discover ] super.word8;
 
