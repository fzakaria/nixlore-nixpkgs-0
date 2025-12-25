From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/60] haskellPackages.pdftotext: remove redundant poppler input
Date: Thu, 25 Dec 2025 18:56:38 +0000
Message-ID: <474176.patch.df4f4e2b06ea@nixpkgs.nixlore.dev>
In-Reply-To: <474176@nixpkgs.nixlore.dev>
References: <474176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474176/commits/df4f4e2b06ea80971234b7ae81c3a7f65b92b17a
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatically provided since 5a80601f9795a42d12c6358a3fa10c025df79046.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4fb08c1ce696..af78708b231b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2944,7 +2944,7 @@ with haskellLib;
       substituteInPlace pdftotext.cabal --replace-quiet BSD3 BSD-3-Clause
     ''
     + (drv.postPatch or "");
-  }) (addExtraLibrary pkgs.pkg-config (addExtraLibrary pkgs.poppler super.pdftotext));
+  }) super.pdftotext;
 
   # QuickCheck <2.15
   # https://github.com/google/proto-lens/issues/403
