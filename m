From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.pdftotext: use existing poppler-cpp input
Date: Fri, 07 Nov 2025 12:56:17 +0000
Message-ID: <459447.patch.2f1f72d5a2ea@nixpkgs.nixlore.dev>
In-Reply-To: <459447@nixpkgs.nixlore.dev>
References: <459447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459447/commits/2f1f72d5a2ea8d96f5ba200567815cb6d43d79f3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is correctly added to libraryPkgconfigDepends where it needs to go.
We could drop this in the future if we add a corresponding mapping to
cabal2nix.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cc24b84c8ea4..ce2c3143bb67 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2944,7 +2944,7 @@ with haskellLib;
       substituteInPlace pdftotext.cabal --replace-quiet BSD3 BSD-3-Clause
     ''
     + (drv.postPatch or "");
-  }) (addExtraLibrary pkgs.pkg-config (addExtraLibrary pkgs.poppler super.pdftotext));
+  }) (super.pdftotext.override { poppler-cpp = pkgs.poppler; });
 
   # QuickCheck <2.15
   # https://github.com/google/proto-lens/issues/403
