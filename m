From: "nanoknot" <nanoknot2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hunspellDicts.fr-moderne: remove
Date: Sun, 26 Jul 2026 23:41:43 +0000
Message-ID: <546121.patch.39334deb767f@nixpkgs.nixlore.dev>
In-Reply-To: <546121@nixpkgs.nixlore.dev>
References: <546121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546121/commits/39334deb767feafb4b1ac9a2111bd57d507eb0dc
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't exist in the new versions of the french dictionary.

- Update the description of fr-classique which references fr-moderne.
- Update the ibus-typing-booster's default dictionary list from
  fr-moderne to fr-classique
- Update the ibus-typing-booster's documentation
---
 doc/packages/ibus.section.md                  |  2 +-
 doc/release-notes/rl-2611.section.md          |  2 ++
 pkgs/by-name/hu/hunspell/dictionaries.nix     | 21 ++++++-------------
 .../ibus-typing-booster/wrapper.nix           |  2 +-
 4 files changed, 10 insertions(+), 17 deletions(-)

diff --git a/doc/packages/ibus.section.md b/doc/packages/ibus.section.md
index 4f298db35943..3aaed07efa30 100644
--- a/doc/packages/ibus.section.md
+++ b/doc/packages/ibus.section.md
@@ -21,7 +21,7 @@ On NixOS, you need to explicitly enable `ibus` with given engines before customi
 
 ## Using custom hunspell dictionaries {#sec-ibus-typing-booster-customize-hunspell}
 
-The IBus engine is based on `hunspell` to support completion in many languages. By default, the dictionaries `de-de`, `en-us`, `fr-moderne` `es-es`, `it-it`, `sv-se` and `sv-fi` are in use. To add another dictionary, the package can be overridden like this:
+The IBus engine is based on `hunspell` to support completion in many languages. By default, the dictionaries `de-de`, `en-us`, `fr-classique`, `es-es`, `it-it`, `sv-se` and `sv-fi` are in use. To add another dictionary, the package can be overridden like this:
 
 ```nix
 ibus-engines.typing-booster.override {
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 177671d046e3..9692d242f2b9 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -155,6 +155,8 @@
 
 - `fittrackee` 1.0.0 now requires postgres with postgis. The [upgrade guide](https://docs.fittrackee.org/en/upgrading-to-1.0.0.html) has steps to prepare for this upgrade.
 
+- `hunspellDicts.fr-moderne` has been removed because it was removed upstream. `fr-classique` is now the default. `hunspellDicts.fr-*` packages have been updated to 7.7 and they now use [Grammalecte](https://www.grammalecte.net/).
+
 ### Deprecations {#sec-nixpkgs-release-26.11-lib-deprecations}
 
 - Setting `config.allowBrokenPredicate` is deprecated in favor of
diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index d23a0a9dd674..66ec6f19b1bd 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -1,6 +1,7 @@
 # hunspell dictionaries
 
 {
+  config,
   lib,
   stdenv,
   fetchurl,
@@ -643,24 +644,11 @@ rec {
     dictFileName = "fr-classique";
     shortDescription = "French (classic)";
     longDescription = ''
-      Ce dictionnaire est une extension du dictionnaire «Moderne» et propose
-      en sus des graphies alternatives, parfois encore très usitées, parfois
-      tombées en désuétude.
+      Ce dictionnaire propose l’orthographe usuelle du français, avec en sus
+      quelques graphies nouvelles rectifiant les incohérences passées.
     '';
   };
 
-  fr-moderne = mkDictFromGrammalecte {
-    shortName = "fr-moderne";
-    dictFileName = "fr-moderne";
-    shortDescription = "French (modern)";
-    longDescription = ''
-      Ce dictionnaire propose une sélection des graphies classiques et
-      réformées, suivant la lente évolution de l’orthographe actuelle. Ce
-      dictionnaire contient les graphies les moins polémiques de la réforme.
-    '';
-    isDefault = true;
-  };
-
   fr-reforme1990 = mkDictFromGrammalecte {
     shortName = "fr-reforme1990";
     dictFileName = "fr-reforme1990";
@@ -1305,3 +1293,6 @@ rec {
     };
   };
 }
+// lib.optionalAttrs config.allowAliases {
+  fr-moderne = throw "'fr-moderne' was removed because it doesn't exist upstream anymore"; # Added 2026-07-27
+}
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix
index bd25b492bb78..b6af8a3e4f1b 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix
@@ -9,7 +9,7 @@
     "en-gb-ise"
     "en-us"
     "es-es"
-    "fr-moderne"
+    "fr-classique"
     "it-it"
     "sv-se"
     "sv-fi"
