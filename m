From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/51] haskellPackages.pdftotext: move jailbreak into overrideCabal
Date: Tue, 11 Nov 2025 09:59:54 +0000
Message-ID: <460624.patch.4d5a2f46e33f@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624/commits/4d5a2f46e33fbaea062b47b8e8e73a001f581b29
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18e4ed738312e03f66e5b9b0b458beeed0e5a9a1)
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 79dab6bf1588..4fb08c1ce696 100644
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
