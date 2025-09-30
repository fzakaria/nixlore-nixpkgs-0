From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] echidna: run hpack in prePatch
Date: Tue, 30 Sep 2025 14:04:33 +0000
Message-ID: <447488.patch.80d57251def0@nixpkgs.nixlore.dev>
In-Reply-To: <447488@nixpkgs.nixlore.dev>
References: <447488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447488/commits/80d57251def07c1af94c7a4919cbcd46cad7e999
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches cabal2nix generated expressions. We assume that the cabal
file exists after the user supplied prePatch.
---
 pkgs/by-name/ec/echidna/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
index 1a6376cba4a5..ca4ca1d3c090 100644
--- a/pkgs/by-name/ec/echidna/package.nix
+++ b/pkgs/by-name/ec/echidna/package.nix
@@ -96,7 +96,7 @@ haskellPackages.mkDerivation rec {
     makeWrapper
   ];
 
-  preConfigure = ''
+  prePatch = ''
     hpack
   '';
 
