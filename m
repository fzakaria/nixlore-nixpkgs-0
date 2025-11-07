From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.pdftotext: move jailbreak into overrideCabal
Date: Fri, 07 Nov 2025 12:56:16 +0000
Message-ID: <459447.patch.18e4ed738312@nixpkgs.nixlore.dev>
In-Reply-To: <459447@nixpkgs.nixlore.dev>
References: <459447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459447/commits/18e4ed738312e03f66e5b9b0b458beeed0e5a9a1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d31e2e788679..cc24b84c8ea4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2932,6 +2932,7 @@ with haskellLib;
   zinza = dontCheck super.zinza;
 
   pdftotext = overrideCabal (drv: {
+    jailbreak = true;
     postPatch = ''
       # Fixes https://todo.sr.ht/~geyaeb/haskell-pdftotext/6
       substituteInPlace pdftotext.cabal --replace-quiet c-sources cxx-sources
@@ -2943,7 +2944,7 @@ with haskellLib;
       substituteInPlace pdftotext.cabal --replace-quiet BSD3 BSD-3-Clause
     ''
     + (drv.postPatch or "");
-  }) (doJailbreak (addExtraLibrary pkgs.pkg-config (addExtraLibrary pkgs.poppler super.pdftotext)));
+  }) (addExtraLibrary pkgs.pkg-config (addExtraLibrary pkgs.poppler super.pdftotext));
 
   # QuickCheck <2.15
   # https://github.com/google/proto-lens/issues/403
