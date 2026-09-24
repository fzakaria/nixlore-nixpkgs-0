From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDicts.fr-{any,classique,moderne,reforme1990}: drop
Date: Thu, 24 Sep 2026 10:04:01 +0000
Message-ID: <566463.patch.b7e756246c1a@nixpkgs.nixlore.dev>
In-Reply-To: <566463@nixpkgs.nixlore.dev>
References: <566463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566463/commits/b7e756246c1af930cd7363a928d95f6d034929e5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/ibus.section.md                  |  2 +-
 pkgs/by-name/hu/hunspell/dictionaries.nix     | 83 -------------------
 .../ibus-typing-booster/wrapper.nix           |  1 -
 3 files changed, 1 insertion(+), 85 deletions(-)

diff --git a/doc/packages/ibus.section.md b/doc/packages/ibus.section.md
index 4f298db35943..2870cba609e7 100644
--- a/doc/packages/ibus.section.md
+++ b/doc/packages/ibus.section.md
@@ -21,7 +21,7 @@ On NixOS, you need to explicitly enable `ibus` with given engines before customi
 
 ## Using custom hunspell dictionaries {#sec-ibus-typing-booster-customize-hunspell}
 
-The IBus engine is based on `hunspell` to support completion in many languages. By default, the dictionaries `de-de`, `en-us`, `fr-moderne` `es-es`, `it-it`, `sv-se` and `sv-fi` are in use. To add another dictionary, the package can be overridden like this:
+The IBus engine is based on `hunspell` to support completion in many languages. By default, the dictionaries `de-de`, `en-us`, `es-es`, `it-it`, `sv-se` and `sv-fi` are in use. To add another dictionary, the package can be overridden like this:
 
 ```nix
 ibus-engines.typing-booster.override {
diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 9ca7e0e7a303..e5bfa27ef0b5 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -146,44 +146,6 @@ let
       '';
     };
 
-  mkDictFromDicollecte =
-    {
-      shortName,
-      shortDescription,
-      longDescription,
-      dictFileName,
-      isDefault ? false,
-    }:
-    mkDict rec {
-      inherit dictFileName;
-      version = "5.3";
-      pname = "hunspell-dict-${shortName}-dicollecte";
-      readmeFile = "README_dict_fr.txt";
-      src = fetchurl {
-        url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${version}.zip";
-        sha256 = "0ca7084jm7zb1ikwzh1frvpb97jn27i7a5d48288h2qlfp068ik0";
-      };
-      meta = {
-        inherit longDescription;
-        description = "Hunspell dictionary for ${shortDescription} from Dicollecte";
-        homepage = "https://www.dicollecte.org/home.php?prj=fr";
-        license = lib.licenses.mpl20;
-        maintainers = with lib.maintainers; [ renzo ];
-        platforms = lib.platforms.all;
-      };
-      nativeBuildInputs = [ unzip ];
-      sourceRoot = ".";
-      unpackCmd = ''
-        unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile}
-      '';
-      postInstall = lib.optionalString isDefault ''
-        for ext in aff dic; do
-          ln -sv $out/share/hunspell/${dictFileName}.$ext $out/share/hunspell/fr_FR.$ext
-          ln -sv $out/share/myspell/dicts/${dictFileName}.$ext $out/share/myspell/dicts/fr_FR.$ext
-        done
-      '';
-    };
-
   mkDictFromWordlist =
     {
       shortName,
@@ -626,51 +588,6 @@ rec {
     dictFileName = "es_VE";
   };
 
-  # FRENCH
-
-  fr-any = mkDictFromDicollecte {
-    shortName = "fr-any";
-    dictFileName = "fr-toutesvariantes";
-    shortDescription = "French (any variant)";
-    longDescription = ''
-      Ce dictionnaire contient les nouvelles et les anciennes graphies des
-      mots concernés par la réforme de 1990.
-    '';
-  };
-
-  fr-classique = mkDictFromDicollecte {
-    shortName = "fr-classique";
-    dictFileName = "fr-classique";
-    shortDescription = "French (classic)";
-    longDescription = ''
-      Ce dictionnaire est une extension du dictionnaire «Moderne» et propose
-      en sus des graphies alternatives, parfois encore très usitées, parfois
-      tombées en désuétude.
-    '';
-  };
-
-  fr-moderne = mkDictFromDicollecte {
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
-  fr-reforme1990 = mkDictFromDicollecte {
-    shortName = "fr-reforme1990";
-    dictFileName = "fr-reforme1990";
-    shortDescription = "French (1990 reform)";
-    longDescription = ''
-      Ce dictionnaire ne connaît que les graphies nouvelles des mots concernés
-      par la réforme de 1990.
-    '';
-  };
-
   # ITALIAN
 
   it_IT = it-it;
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix
index bd25b492bb78..5c3fb68c9855 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix
@@ -9,7 +9,6 @@
     "en-gb-ise"
     "en-us"
     "es-es"
-    "fr-moderne"
     "it-it"
     "sv-se"
     "sv-fi"
