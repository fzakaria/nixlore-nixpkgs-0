From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] haskellPackages.vaultenv: run hpack in prePatch
Date: Mon, 22 Sep 2025 12:33:33 +0000
Message-ID: <445213.patch.7c76fbf6afbb@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/7c76fbf6afbb7a1b0b31fca5f315a20412aa2d79
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches cabal2nix generated expressions. We assume that the cabal
file exists after the user supplied prePatch.
---
 pkgs/development/tools/haskell/vaultenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/vaultenv/default.nix b/pkgs/development/tools/haskell/vaultenv/default.nix
index ee9d867c128d..ad645ef016ec 100644
--- a/pkgs/development/tools/haskell/vaultenv/default.nix
+++ b/pkgs/development/tools/haskell/vaultenv/default.nix
@@ -46,6 +46,7 @@ mkDerivation rec {
   prePatch = ''
     substituteInPlace package.yaml \
         --replace -Werror ""
+    hpack
   '';
 
   isLibrary = false;
@@ -82,7 +83,6 @@ mkDerivation rec {
     hspec-expectations
     quickcheck-instances
   ];
-  preConfigure = "hpack";
   homepage = "https://github.com/channable/vaultenv#readme";
   description = "Runs processes with secrets from HashiCorp Vault";
   license = lib.licenses.bsd3;
