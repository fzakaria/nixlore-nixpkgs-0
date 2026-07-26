From: "nanoknot" <nanoknot2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hunspellDicts.fr-*: 5.3 -> 7.7, dicollecte.org -> grammalecte.net
Date: Sun, 26 Jul 2026 23:41:42 +0000
Message-ID: <546121.patch.922f1e2b5d30@nixpkgs.nixlore.dev>
In-Reply-To: <546121@nixpkgs.nixlore.dev>
References: <546121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546121/commits/922f1e2b5d30fdfca3c215ebde8c33f1d252cc5d
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to Grammalecte because Dicollecte is defunct. See #480639
---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 9ca7e0e7a303..d23a0a9dd674 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -146,7 +146,7 @@ let
       '';
     };
 
-  mkDictFromDicollecte =
+  mkDictFromGrammalecte =
     {
       shortName,
       shortDescription,
@@ -156,17 +156,17 @@ let
     }:
     mkDict rec {
       inherit dictFileName;
-      version = "5.3";
-      pname = "hunspell-dict-${shortName}-dicollecte";
+      version = "7.7";
+      pname = "hunspell-dict-${shortName}-grammalecte";
       readmeFile = "README_dict_fr.txt";
       src = fetchurl {
-        url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${version}.zip";
-        sha256 = "0ca7084jm7zb1ikwzh1frvpb97jn27i7a5d48288h2qlfp068ik0";
+        url = "https://www.grammalecte.net/dic/hunspell-french-dictionaries-v${version}.zip";
+        sha256 = "sha256-RDFNmS+UtGWMMahu8jUXJKQwZ1MbCvNkP5G/AiDu5hY=";
       };
       meta = {
         inherit longDescription;
-        description = "Hunspell dictionary for ${shortDescription} from Dicollecte";
-        homepage = "https://www.dicollecte.org/home.php?prj=fr";
+        description = "Hunspell dictionary for ${shortDescription} from Grammalecte";
+        homepage = "https://www.grammalecte.net";
         license = lib.licenses.mpl20;
         maintainers = with lib.maintainers; [ renzo ];
         platforms = lib.platforms.all;
@@ -628,7 +628,7 @@ rec {
 
   # FRENCH
 
-  fr-any = mkDictFromDicollecte {
+  fr-any = mkDictFromGrammalecte {
     shortName = "fr-any";
     dictFileName = "fr-toutesvariantes";
     shortDescription = "French (any variant)";
@@ -638,7 +638,7 @@ rec {
     '';
   };
 
-  fr-classique = mkDictFromDicollecte {
+  fr-classique = mkDictFromGrammalecte {
     shortName = "fr-classique";
     dictFileName = "fr-classique";
     shortDescription = "French (classic)";
@@ -649,7 +649,7 @@ rec {
     '';
   };
 
-  fr-moderne = mkDictFromDicollecte {
+  fr-moderne = mkDictFromGrammalecte {
     shortName = "fr-moderne";
     dictFileName = "fr-moderne";
     shortDescription = "French (modern)";
@@ -661,7 +661,7 @@ rec {
     isDefault = true;
   };
 
-  fr-reforme1990 = mkDictFromDicollecte {
+  fr-reforme1990 = mkDictFromGrammalecte {
     shortName = "fr-reforme1990";
     dictFileName = "fr-reforme1990";
     shortDescription = "French (1990 reform)";
