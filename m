From: "EKHH" <90589480+ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyphen: refactor, update, and add new languages
Date: Sat, 07 Nov 2026 09:21:34 +0000
Message-ID: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
In-Reply-To: <584346@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346/commits/e5ef995155b0a81d6909df4b247d7ae10ad271e9
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyphen/dictionaries.nix | 746 +++++++++++-------------
 1 file changed, 335 insertions(+), 411 deletions(-)

diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
index 333c58404877..ee8fd911da0f 100644
--- a/pkgs/by-name/hy/hyphen/dictionaries.nix
+++ b/pkgs/by-name/hy/hyphen/dictionaries.nix
@@ -1,35 +1,39 @@
 # hyphen dictionaries
 
 {
+  fetchgit,
   hyphen,
-  stdenv,
   lib,
-  fetchgit,
+  stdenv,
   symlinkJoin,
 }:
 
 let
-  # this does not assume any structure for dictFilePath and readmeFilePath
-  mkDictFromLibreofficeGitCustom =
+  mkDictFromLibreOfficeGit =
     {
-      subdir,
-      shortName,
-      dictFileName,
-      shortDescription,
-      dictFilePath,
-      filenameAliases ? "",
-      readmeFilePath ? "",
+      dictFilename,
+      hasReadme ? true,
+      embeddedReadme ? false,
+      # Relative to the directory of the dictionary.
+      readmeFilePath ? "README_hyph_${dictFilename}.txt",
+      shortName ? (lib.replaceString "_" "-" (lib.toLower dictFilename)),
+      shortDescription ? dictFilename,
+      dictAliases ? [ ],
     }:
     stdenv.mkDerivation rec {
-      version = "24.8";
+      version = "26.2.7.3";
       pname = "hyphen-dict-${shortName}-libreoffice";
+      __structuredAttrs = true;
+      dontBuild = true;
+
       src = fetchgit {
-        url = "https://anongit.freedesktop.org/git/libreoffice/dictionaries.git";
-        rev = "e4ad1862342d7e1365978499ca951ae4788c9dc0";
-        hash = "sha256-sv3KnmrewE1dRxeO+TqfOjfHjoJpzJ6p8MdBDiT3Ips=";
+        url = "https://git.libreoffice.org/dictionaries";
+        tag = "libreoffice-${version}";
+        hash = "sha256-mLnwfmc+kR1NcxTkc1PShmNTB4bTfiM0IgFR/W3ueiY=";
       };
+
       meta = {
-        description = "Hyphen dictionary for ${shortDescription} from LibreOffice";
+        description = "Hyphenation dictionary for ${shortDescription} from LibreOffice";
         homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
         license = lib.licenses.mpl20;
         maintainers = with lib.maintainers; [
@@ -38,219 +42,200 @@ let
         ];
         platforms = lib.platforms.all;
       };
-      dontBuild = true;
+
       installPhase = ''
         runHook preInstall
-        cd $src/${subdir}
-        install -dm755 "$out/share/hyphen"
-        install -m644 "${dictFilePath}" "$out/share/hyphen"
-        # Aliases can be found in dictionaries.xcu.
-        for lang in ${filenameAliases}; do
-          ln -s "$out/share/hyphen/hyph_${dictFileName}.dic" "$out/share/hyphen/hyph_$lang.dic"
+
+        # Dictionary files relocate to unpredictable places with each release; these simplify maintenance.
+        DICT_FILE_PATH="$(find "$src" -type f -name "hyph_${dictFilename}.dic" -print -quit 2>/dev/null)"
+        if [ -z "$DICT_FILE_PATH" ]; then
+          echo "Could not find the hyphenation dictionary file for ${shortName}." 1>&2
+          exit 2
+        fi
+        DICT_FILE_OUT="$out/share/hyphen/$(basename "$DICT_FILE_PATH")"
+        install -Dm644 "$DICT_FILE_PATH" "$DICT_FILE_OUT"
+        for alias in ${lib.concatStringsSep " " dictAliases}; do
+          ln -s "$out/share/hyphen/hyph_${dictFilename}.dic" "$out/share/hyphen/hyph_$alias.dic"
         done
-        # docs
-        if [ -n "${readmeFilePath}" ]; then
-          install -dm755 "$out/share/doc/"
-          install -m644 "${readmeFilePath}" "$out/share/doc/${pname}.txt"
+
+        if ${lib.boolToString hasReadme}; then
+          # Use approximately the same naming scheme as the dictionary files to increase discoverability.
+          # We cannot use the original name of the README file because a few of them are ambiguous.
+          README_FILE_OUT="$out/share/doc/hyphen/README_hyph_${dictFilename}${
+            let
+              filenameExtension = lib.match ".*(\\.[^.]+)$" (lib.baseNameOf readmeFilePath);
+            in
+            if filenameExtension == null then "" else lib.head filenameExtension
+          }"
+          if ${lib.boolToString embeddedReadme}; then
+            README_FILE_PATH="$(mktemp)"
+            printf "%s\n\n" "This document was generated automatically by nixpkgs. It contains comments from the hyphenation dictionary file for ${shortDescription} (${shortName}). Please refer to the dictionary file for more information." > "$README_FILE_PATH"
+            sed -n "s/^%[[:space:]]*//p" "$DICT_FILE_PATH" >> "$README_FILE_PATH"
+          else
+            # README files are almost always located in the same directory as dictionary files.
+            README_FILE_PATH="$(dirname "$DICT_FILE_PATH")/${readmeFilePath}"
+          fi
+          if [ ! -f "$README_FILE_PATH" ]; then
+            echo "Could not find the README file for the hyphenation dictionary ${shortName}." 1>&2
+            exit 3
+          fi
+          install -Dm644 "$README_FILE_PATH" "$README_FILE_OUT"
         fi
+
         runHook postInstall
       '';
     };
 
-  # wrapper for backwards compatibility
-  mkDictFromLibreofficeGit =
-    {
-      subdir,
-      shortName,
-      shortDescription,
-      dictFileName,
-      filenameAliases ? "",
-      readmeFileName ? "",
-    }:
-    mkDictFromLibreofficeGitCustom {
-      inherit subdir;
-      inherit shortName;
-      inherit shortDescription;
-      dictFilePath = "hyph_${dictFileName}.dic";
-      dictFileName = dictFileName;
-      filenameAliases = filenameAliases;
-      readmeFilePath = if (readmeFileName != "") then "README_${readmeFileName}.txt" else "";
-    };
-
   dicts = rec {
+    # A list of hyphenation dictionaries is available at
+    # <https://wiki.documentfoundation.org/Development/Dictionaries>
+    # Language aliases can be found in `dictionaries.xcu` files under `Locales`
+    # props in nodes with `HyphDic_` prefix. Note that each file may contain
+    # more than one such node.
 
-    # see https://wiki.documentfoundation.org/Development/Dictionaries
-    # for a list of available hyphenation dictionaries
-
-    # see https://github.com/LibreOffice/dictionaries
-    # for the sources and to find the names of the README files
+    # PLEASE KEEP THIS LIST IN ALPHABETICAL ORDER.
 
     # AFRIKAANS
-
     af_NA = af-za;
     af_ZA = af-za;
-    af-za = mkDictFromLibreofficeGit {
-      subdir = "af_ZA";
-      shortName = "af-za";
+    af-za = mkDictFromLibreOfficeGit {
       shortDescription = "Afrikaans";
-      dictFileName = "af_ZA";
-      filenameAliases = "af_NA";
-      readmeFileName = "af_ZA";
+      dictFilename = "af_ZA";
+      dictAliases = [ "af_NA" ];
+      hasReadme = false;
     };
 
-    # ASSAMESE
+    # ALBANIAN
+    sq_AL = sq-al;
+    sq-al = mkDictFromLibreOfficeGit {
+      shortDescription = "Albanian";
+      dictFilename = "sq_AL";
+    };
 
+    # ASSAMESE
     as_IN = as-in;
-    as-in = mkDictFromLibreofficeGit {
-      subdir = "as_IN";
-      shortName = "as-in";
+    as-in = mkDictFromLibreOfficeGit {
       shortDescription = "Assamese";
-      dictFileName = "as_IN";
-      readmeFileName = "as_IN";
+      dictFilename = "as_IN";
+      embeddedReadme = true;
     };
 
     # BELARUSSIAN
-
     be_BY = be-by;
-    be-by = mkDictFromLibreofficeGit {
-      subdir = "be_BY";
-      shortName = "be-by";
+    be-by = mkDictFromLibreOfficeGit {
       shortDescription = "Belarussian";
-      dictFileName = "be_BY";
-      readmeFileName = "be_BY";
+      dictFilename = "be_BY";
+      readmeFilePath = "README_be_BY.txt";
     };
 
     # BULGARIAN
-
     bg_BG = bg-bg;
-    bg-bg = mkDictFromLibreofficeGit {
-      subdir = "bg_BG";
-      shortName = "bg-bg";
+    bg-bg = mkDictFromLibreOfficeGit {
       shortDescription = "Bulgarian";
-      dictFileName = "bg_BG";
-      readmeFileName = "hyph_bg_BG";
+      dictFilename = "bg_BG";
     };
 
     # CATALAN
-
-    ca_ES_valencia = ca-es;
     ca_AD = ca-es;
+    ca_ES = ca-es;
+    ca_ES_valencia = ca-es;
     ca_FR = ca-es;
     ca_IT = ca-es;
-    ca_ES = ca-es;
-    ca-es = mkDictFromLibreofficeGitCustom {
-      subdir = "ca";
+    ca-es = mkDictFromLibreOfficeGit {
       shortName = "ca-es";
       shortDescription = "Catalan";
-      dictFileName = "ca";
-      filenameAliases = "ca_ES_valencia ca_AD ca_FR ca_IT";
-      dictFilePath = "dictionaries/hyph_ca.dic";
-      readmeFilePath = "README_hyph_ca.txt";
+      dictFilename = "ca";
+      dictAliases = [
+        "ca_AD"
+        "ca_ES"
+        "ca_ES_valencia"
+        "ca_FR"
+        "ca_IT"
+      ];
+      readmeFilePath = "../README_hyph_ca.txt";
     };
 
-    # CZECH
+    # CROATIAN
+    hr_HR = hr-hr;
+    hr-hr = mkDictFromLibreOfficeGit {
+      shortDescription = "Croatian";
+      dictFilename = "hr_HR";
+    };
 
+    # CZECH
     cs_CZ = cs-cz;
-    cs-cz = mkDictFromLibreofficeGit {
-      subdir = "cs_CZ";
-      shortName = "cs-cz";
+    cs-cz = mkDictFromLibreOfficeGit {
       shortDescription = "Czech";
-      dictFileName = "cs_CZ";
-      readmeFileName = "cs";
+      dictFilename = "cs_CZ";
+      readmeFilePath = "README_cs.txt";
     };
 
     # DANISH
-
     da_DK = da-dk;
-    da-dk = mkDictFromLibreofficeGitCustom {
-      subdir = "da_DK";
-      shortName = "da-dk";
+    da-dk = mkDictFromLibreOfficeGit {
       shortDescription = "Danish";
-      dictFileName = "da_DK";
-      dictFilePath = "hyph_da_DK.dic";
+      dictFilename = "da_DK";
       readmeFilePath = "HYPH_da_DK_README.txt";
     };
 
-    # GERMAN
-
-    de_DE = de-de;
-    de-de = mkDictFromLibreofficeGit {
-      subdir = "de";
-      shortName = "de-de";
-      shortDescription = "German (Germany)";
-      dictFileName = "de_DE";
-      readmeFileName = "hyph_de";
-    };
-
-    de_AT = de-at;
-    de-at = mkDictFromLibreofficeGit {
-      subdir = "de";
-      shortName = "de-at";
-      shortDescription = "German (Austria)";
-      dictFileName = "de_AT";
-      readmeFileName = "hyph_de";
-    };
-
-    de_CH = de-ch;
-    de-ch = mkDictFromLibreofficeGit {
-      subdir = "de";
-      shortName = "de-ch";
-      shortDescription = "German (Switzerland)";
-      dictFileName = "de_CH";
-      readmeFileName = "hyph_de";
-    };
-
-    # GREEK
-
-    el_GR = el-gr;
-    el-gr = mkDictFromLibreofficeGit {
-      subdir = "el_GR";
-      shortName = "el-gr";
-      shortDescription = "Greek";
-      dictFileName = "el_GR";
-      readmeFileName = "hyph_el_GR";
+    # DUTCH
+    nl_BE = nl-nl;
+    nl_NL = nl-nl;
+    nl-nl = mkDictFromLibreOfficeGit {
+      shortDescription = "Dutch";
+      dictFilename = "nl_NL";
+      dictAliases = [ "nl_BE" ];
+      readmeFilePath = "desc_nl.txt";
     };
 
     # ENGLISH
-
-    en_GB = en-gb;
-    en_ZA = en-gb;
-    en_NA = en-gb;
-    en_ZW = en-gb;
     en_AU = en-gb;
+    en_BS = en-gb;
+    en_BZ = en-gb;
     en_CA = en-gb;
+    en_GB = en-gb;
+    en_GH = en-gb;
     en_IE = en-gb;
     en_IN = en-gb;
-    en_BZ = en-gb;
-    en_BS = en-gb;
-    en_GH = en-gb;
     en_JM = en-gb;
     en_MW = en-gb;
+    en_NA = en-gb;
     en_NZ = en-gb;
     en_TT = en-gb;
-    en-gb = mkDictFromLibreofficeGit {
-      subdir = "en";
-      shortName = "en-gb";
+    en_ZA = en-gb;
+    en_ZW = en-gb;
+    en-gb = mkDictFromLibreOfficeGit {
       shortDescription = "English (Great Britain)";
-      dictFileName = "en_GB";
-      filenameAliases = "en_ZA en_NA en_ZW en_AU en_CA en_IE en_IN en_BZ en_BS en_GH en_JM en_MW en_NZ en_TT";
-      readmeFileName = "hyph_en_GB";
+      dictFilename = "en_GB";
+      dictAliases = [
+        "en_AU"
+        "en_BS"
+        "en_BZ"
+        "en_CA"
+        "en_GH"
+        "en_IE"
+        "en_IN"
+        "en_JM"
+        "en_MW"
+        "en_NA"
+        "en_NZ"
+        "en_TT"
+        "en_ZA"
+        "en_ZW"
+      ];
     };
-
     en_US = en-us;
     en-us = stdenv.mkDerivation {
-      nativeBuildInputs = hyphen.nativeBuildInputs;
-      version = hyphen.version;
       pname = "hyphen-dict-en-us";
-      src = hyphen.src;
+      inherit (hyphen) nativeBuildInputs src version;
       meta = {
         inherit (hyphen.meta)
           homepage
-          platforms
           license
           maintainers
+          platforms
           ;
-        description = "Hyphen dictionary for English (United States)";
+        description = "Hyphenation dictionary for English (United States)";
       };
       installPhase = ''
         runHook preInstall
@@ -260,410 +245,349 @@ let
     };
 
     # ESPERANTO
-
-    eo = mkDictFromLibreofficeGitCustom {
-      subdir = "eo";
-      shortName = "eo";
+    eo = mkDictFromLibreOfficeGit {
       shortDescription = "Esperanto";
-      dictFileName = "eo";
-      dictFilePath = "hyph_eo.dic";
+      dictFilename = "eo";
       readmeFilePath = "desc_eo.txt";
     };
 
-    # SPANISH
-
-    es_AR = es-es;
-    es_BO = es-es;
-    es_CL = es-es;
-    es_CO = es-es;
-    es_CR = es-es;
-    es_CU = es-es;
-    es_DO = es-es;
-    es_EC = es-es;
-    es_GQ = es-es;
-    es_GT = es-es;
-    es_HN = es-es;
-    es_MX = es-es;
-    es_NI = es-es;
-    es_PA = es-es;
-    es_PE = es-es;
-    es_PH = es-es;
-    es_PR = es-es;
-    es_PY = es-es;
-    es_SV = es-es;
-    es_US = es-es;
-    es_UY = es-es;
-    es_VE = es-es;
-    es_ES = es-es;
-    es-es = mkDictFromLibreofficeGit {
-      subdir = "es";
-      shortName = "es-es";
-      shortDescription = "Spanish";
-      dictFileName = "es";
-      filenameAliases = "es_AR es_BO es_CL es_CO es_CR es_CU es_DO es_EC es_GQ es_GT es_HN es_MX es_NI es_PA es_PE es_PH es_PR es_PY es_SV es_US es_UY es_VE";
-      readmeFileName = "hyph_es";
-    };
-
     # ESTONIAN
-
     et_EE = et-ee;
-    et-ee = mkDictFromLibreofficeGit {
-      subdir = "et_EE";
-      shortName = "et-ee";
+    et-ee = mkDictFromLibreOfficeGit {
       shortDescription = "Estonian";
-      dictFileName = "et_EE";
-      readmeFileName = "hyph_et_EE";
+      dictFilename = "et_EE";
     };
 
     # FRENCH
-
     fr_BE = fr-fr;
     fr_CA = fr-fr;
     fr_CH = fr-fr;
+    fr_FR = fr-fr;
     fr_LU = fr-fr;
     fr_MC = fr-fr;
-    fr_FR = fr-fr;
-    fr-fr = mkDictFromLibreofficeGit {
-      subdir = "fr_FR";
+    fr-fr = mkDictFromLibreOfficeGit {
       shortName = "fr-fr";
       shortDescription = "French";
-      dictFileName = "fr";
-      filenameAliases = "fr_BE fr_CA fr_CH fr_LU fr_MC";
-      readmeFileName = "hyph_fr";
+      dictAliases = [
+        "fr_BE"
+        "fr_CA"
+        "fr_CH"
+        "fr_FR"
+        "fr_LU"
+        "fr_MC"
+      ];
+      dictFilename = "fr";
     };
 
     # GALICIAN
-
     gl_ES = gl-es;
-    gl-es = mkDictFromLibreofficeGit {
-      subdir = "gl";
+    gl-es = mkDictFromLibreOfficeGit {
       shortName = "gl-es";
       shortDescription = "Galician";
-      dictFileName = "gl";
-      readmeFileName = "hyph-gl";
+      dictFilename = "gl";
+      # This one uses a hyphen instead of an underscore for some reason.
+      readmeFilePath = "README_hyph-gl.txt";
     };
 
-    # CROATIAN
+    # GERMAN
+    de_AT = de-at;
+    de-at = mkDictFromLibreOfficeGit {
+      shortDescription = "German (Austria)";
+      dictFilename = "de_AT";
+      readmeFilePath = "README_hyph_de.txt";
+    };
+    de_CH = de-ch;
+    de-ch = mkDictFromLibreOfficeGit {
+      shortDescription = "German (Switzerland)";
+      dictFilename = "de_CH";
+      readmeFilePath = "README_hyph_de.txt";
+    };
+    de_DE = de-de;
+    de-de = mkDictFromLibreOfficeGit {
+      shortDescription = "German (Germany)";
+      dictFilename = "de_DE";
+      readmeFilePath = "README_hyph_de.txt";
+    };
 
-    hr_HR = hr-hr;
-    hr-hr = mkDictFromLibreofficeGit {
-      subdir = "hr_HR";
-      shortName = "hr-hr";
-      shortDescription = "Croatian";
-      dictFileName = "hr_HR";
-      readmeFileName = "hyph_hr_HR";
+    # GREEK
+    el_GR = el-gr;
+    el-gr = mkDictFromLibreOfficeGit {
+      shortDescription = "Greek";
+      dictFilename = "el_GR";
     };
 
     # HUNGARIAN
-
     hu_HU = hu-hu;
-    hu-hu = mkDictFromLibreofficeGit {
-      subdir = "hu_HU";
-      shortName = "hu-hu";
+    hu-hu = mkDictFromLibreOfficeGit {
       shortDescription = "Hungarian";
-      dictFileName = "hu_HU";
-      readmeFileName = "hyph_hu_HU";
+      dictFilename = "hu_HU";
     };
 
-    # INDONESIAN
+    # ICELANDIC
+    is_IS = is;
+    is = mkDictFromLibreOfficeGit {
+      shortDescription = "Icelandic";
+      dictFilename = "is";
+      dictAliases = [ "is_IS" ];
+      readmeFilePath = "license.txt";
+    };
 
+    # INDONESIAN
     id_ID = id-id;
-    id-id = mkDictFromLibreofficeGitCustom {
-      subdir = "id";
-      shortName = "id-id";
+    id-id = mkDictFromLibreOfficeGit {
       shortDescription = "Indonesian";
-      dictFileName = "id_ID";
-      dictFilePath = "hyph_id_ID.dic";
+      dictFilename = "id_ID";
       readmeFilePath = "README-dict.adoc";
     };
 
     # ITALIAN
-
     it-CH = it-it;
     it_IT = it-it;
-    it-it = mkDictFromLibreofficeGit {
-      subdir = "it_IT";
-      shortName = "it-it";
+    it-it = mkDictFromLibreOfficeGit {
       shortDescription = "Italian";
-      dictFileName = "it_IT";
-      filenameAliases = "it_CH";
-      readmeFileName = "hyph_it_IT";
+      dictFilename = "it_IT";
+      dictAliases = [ "it_CH" ];
     };
 
     # KANNADA
-
     kn_IN = kn-in;
-    kn-in = mkDictFromLibreofficeGitCustom {
-      subdir = "kn_IN";
-      shortName = "kn-in";
+    kn-in = mkDictFromLibreOfficeGit {
       shortDescription = "Kannada";
-      dictFileName = "kn_IN";
-      dictFilePath = "hyph_kn_IN.dic";
-      readmeFilePath = "README-kn_IN.txt";
+      dictFilename = "kn_IN";
+      embeddedReadme = true;
     };
 
-    # LITHUANIAN
+    # LATVIAN
+    lv_LV = lv-lv;
+    lv-lv = mkDictFromLibreOfficeGit {
+      shortDescription = "Latvian";
+      dictFilename = "lv_LV";
+    };
 
+    # LITHUANIAN
     lt_LT = lt-lt;
-    lt-lt = mkDictFromLibreofficeGitCustom {
-      subdir = "lt_LT";
+    lt-lt = mkDictFromLibreOfficeGit {
       shortName = "lt-lt";
       shortDescription = "Lithuanian";
-      dictFileName = "lt";
-      dictFilePath = "hyph_lt.dic";
+      dictFilename = "lt";
       readmeFilePath = "README_hyph";
     };
 
-    # LATVIAN
-
-    lv_LV = lv-lv;
-    lv-lv = mkDictFromLibreofficeGit {
-      subdir = "lv_LV";
-      shortName = "lv-lv";
-      shortDescription = "Latvian";
-      dictFileName = "lv_LV";
-      readmeFileName = "hyph_lv_LV";
+    # MARATHI
+    mr_IN = mr-in;
+    mr-in = mkDictFromLibreOfficeGit {
+      shortDescription = "Marathi";
+      dictFilename = "mr_IN";
+      hasReadme = false;
     };
 
     # MONGOLIAN
-
     mn_MN = mn-mn;
-    mn-mn = mkDictFromLibreofficeGit {
-      subdir = "mn_MN";
-      shortName = "mn-mn";
+    mn-mn = mkDictFromLibreOfficeGit {
       shortDescription = "Mongolian";
-      dictFileName = "mn_MN";
-      readmeFileName = "mn_MN";
-    };
-
-    # DUTCH
-
-    nl_BE = nl-nl;
-    nl_NL = nl-nl;
-    nl-nl = mkDictFromLibreofficeGit {
-      subdir = "nl_NL";
-      shortName = "nl-nl";
-      shortDescription = "Dutch";
-      dictFileName = "nl_NL";
-      filenameAliases = "nl_BE";
-      readmeFileName = "NL";
+      dictFilename = "mn_MN";
+      readmeFilePath = "README_mn_MN.txt";
     };
 
     # NORWEGIAN
-
     nb_NO = nb-no;
-    nb-no = mkDictFromLibreofficeGit {
-      subdir = "no";
-      shortName = "nb-no";
+    nb-no = mkDictFromLibreOfficeGit {
       shortDescription = "Norwegian (Bokmål)";
-      dictFileName = "nb_NO";
-      readmeFileName = "hyph_NO";
+      dictFilename = "nb_NO";
+      readmeFilePath = "README_hyph_NO.txt";
     };
-
     nn_NO = nn-no;
-    nn-no = mkDictFromLibreofficeGit {
-      subdir = "no";
-      shortName = "nn-no";
+    nn-no = mkDictFromLibreOfficeGit {
       shortDescription = "Norwegian (Nynorsk)";
-      dictFileName = "nn_NO";
-      readmeFileName = "hyph_NO";
+      dictFilename = "nn_NO";
+      readmeFilePath = "README_hyph_NO.txt";
     };
 
     # ORIYA
-
     or_IN = or-in;
-    or-in = mkDictFromLibreofficeGit {
-      subdir = "or_IN";
-      shortName = "or-in";
+    or-in = mkDictFromLibreOfficeGit {
       shortDescription = "Oriya";
-      dictFileName = "or_IN";
+      dictFilename = "or_IN";
+      embeddedReadme = true;
     };
 
     # PANJABI
-
     pa_IN = pa-in;
-    pa-in = mkDictFromLibreofficeGit {
-      subdir = "pa_IN";
-      shortName = "pa-in";
+    pa-in = mkDictFromLibreOfficeGit {
       shortDescription = "Panjabi";
-      dictFileName = "pa_IN";
+      dictFilename = "pa_IN";
+      embeddedReadme = true;
     };
 
     # POLISH
-
     pl_PL = pl-pl;
-    pl-pl = mkDictFromLibreofficeGit {
-      subdir = "pl_PL";
-      shortName = "pl-pl";
+    pl-pl = mkDictFromLibreOfficeGit {
       shortDescription = "Polish";
-      dictFileName = "pl_PL";
-      readmeFileName = "pl";
+      dictFilename = "pl_PL";
+      readmeFilePath = "README_pl.txt";
     };
 
     # PORTUGUESE
-
     pt_BR = pt-br;
-    pt-br = mkDictFromLibreofficeGit {
-      subdir = "pt_BR";
-      shortName = "pt-br";
+    pt-br = mkDictFromLibreOfficeGit {
       shortDescription = "Portuguese (Brazil)";
-      dictFileName = "pt_BR";
-      readmeFileName = "hyph_pt_BR";
+      dictFilename = "pt_BR";
     };
-
     pt_PT = pt-pt;
-    pt-pt = mkDictFromLibreofficeGit {
-      subdir = "pt_PT";
-      shortName = "pt-pt";
+    pt-pt = mkDictFromLibreOfficeGit {
       shortDescription = "Portuguese (Portugal)";
-      dictFileName = "pt_PT";
-      readmeFileName = "hyph_pt_PT";
+      dictFilename = "pt_PT";
     };
 
     # ROMANIAN
-
     ro_RO = ro-ro;
-    ro-ro = mkDictFromLibreofficeGit {
-      subdir = "ro";
-      shortName = "ro-ro";
+    ro-ro = mkDictFromLibreOfficeGit {
       shortDescription = "Romanian";
-      dictFileName = "ro_RO";
-      readmeFileName = "RO";
+      dictFilename = "ro_RO";
+      readmeFilePath = "README_EN.txt";
     };
 
     # RUSSIAN
-
     ru_RU = ru-ru;
-    ru-ru = mkDictFromLibreofficeGit {
-      subdir = "ru_RU";
-      shortName = "ru-ru";
+    ru-ru = mkDictFromLibreOfficeGit {
       shortDescription = "Russian (Russia)";
-      dictFileName = "ru_RU";
-      readmeFileName = "ru_RU";
+      dictFilename = "ru_RU";
+      readmeFilePath = "README_ru_RU.txt";
     };
 
     # SANSKRIT
-
     sa_IN = sa-in;
-    sa-in = mkDictFromLibreofficeGit {
-      subdir = "sa_IN";
-      shortName = "sa-in";
+    sa-in = mkDictFromLibreOfficeGit {
       shortDescription = "Sanskrit (India)";
-      dictFileName = "sa_IN";
-    };
-
-    # SLOVAK
-
-    sk_SK = sk-sk;
-    sk-sk = mkDictFromLibreofficeGit {
-      subdir = "sk_SK";
-      shortName = "sk-sk";
-      shortDescription = "Slovak";
-      dictFileName = "sk_SK";
-      readmeFileName = "sk";
-    };
-
-    # SLOVENIAN
-
-    sl_SI = sl-si;
-    sl-si = mkDictFromLibreofficeGit {
-      subdir = "sl_SI";
-      shortName = "sl-si";
-      shortDescription = "Slovenian";
-      dictFileName = "sl_SI";
-      readmeFileName = "hyph_sl_SI";
-    };
-
-    # ALBANIAN
-
-    sq_AL = sq-al;
-    sq-al = mkDictFromLibreofficeGit {
-      subdir = "sq_AL";
-      shortName = "sq-al";
-      shortDescription = "Albanian";
-      dictFileName = "sq_AL";
-      readmeFileName = "hyph_sq_AL";
+      dictFilename = "sa_IN";
+      hasReadme = false;
     };
 
     # SERBIAN
-
     sr_SR = sr-sr;
-    sr-sr = mkDictFromLibreofficeGitCustom {
-      subdir = "sr";
+    sr-sr = mkDictFromLibreOfficeGit {
       shortName = "sr-sr";
       shortDescription = "Serbian (Cyrillic)";
-      dictFileName = "sr";
-      dictFilePath = "hyph_sr.dic";
+      dictFilename = "sr";
       readmeFilePath = "README.txt";
     };
-
     sr_SR_LATN = sr-sr-latn;
-    sr-sr-latn = mkDictFromLibreofficeGitCustom {
-      subdir = "sr";
+    sr-sr-latn = mkDictFromLibreOfficeGit {
       shortName = "sr-sr-latn";
       shortDescription = "Serbian (Latin)";
-      dictFileName = "sr-Latn";
-      dictFilePath = "hyph_sr-Latn.dic";
+      dictFilename = "sr-Latn";
       readmeFilePath = "README.txt";
     };
 
-    # SWEDISH
+    # SLOVAK
+    sk_SK = sk-sk;
+    sk-sk = mkDictFromLibreOfficeGit {
+      shortDescription = "Slovak";
+      dictFilename = "sk_SK";
+      readmeFilePath = "README_sk.txt";
+    };
+
+    # SLOVENIAN
+    sl_SI = sl-si;
+    sl-si = mkDictFromLibreOfficeGit {
+      shortDescription = "Slovenian";
+      dictFilename = "sl_SI";
+    };
+
+    # SPANISH
+    es_AR = es-es;
+    es_BO = es-es;
+    es_CL = es-es;
+    es_CO = es-es;
+    es_CR = es-es;
+    es_CU = es-es;
+    es_DO = es-es;
+    es_EC = es-es;
+    es_ES = es-es;
+    es_GQ = es-es;
+    es_GT = es-es;
+    es_HN = es-es;
+    es_MX = es-es;
+    es_NI = es-es;
+    es_PA = es-es;
+    es_PE = es-es;
+    es_PH = es-es;
+    es_PR = es-es;
+    es_PY = es-es;
+    es_SV = es-es;
+    es_US = es-es;
+    es_UY = es-es;
+    es_VE = es-es;
+    es-es = mkDictFromLibreOfficeGit {
+      shortName = "es-es";
+      shortDescription = "Spanish";
+      dictFilename = "es";
+      dictAliases = [
+        "es_AR"
+        "es_BO"
+        "es_CL"
+        "es_CO"
+        "es_CR"
+        "es_CU"
+        "es_DO"
+        "es_EC"
+        "es_ES"
+        "es_GQ"
+        "es_GT"
+        "es_HN"
+        "es_MX"
+        "es_NI"
+        "es_PA"
+        "es_PE"
+        "es_PH"
+        "es_PR"
+        "es_PY"
+        "es_SV"
+        "es_US"
+        "es_UY"
+        "es_VE"
+      ];
+    };
 
+    # SWEDISH
     sv_FI = sv-se;
     sv_SE = sv-se;
-    sv-se = mkDictFromLibreofficeGit {
-      subdir = "sv_SE";
+    sv-se = mkDictFromLibreOfficeGit {
       shortName = "sv-se";
       shortDescription = "Swedish";
-      dictFileName = "sv";
-      readmeFileName = "hyph_sv";
+      dictFilename = "sv";
     };
 
     # TELUGU
-
     te_IN = te-in;
-    te-in = mkDictFromLibreofficeGit {
-      subdir = "te_IN";
-      shortName = "te-in";
+    te-in = mkDictFromLibreOfficeGit {
       shortDescription = "Telugu";
-      dictFileName = "te_IN";
-      readmeFileName = "hyph_te_IN";
+      dictFilename = "te_IN";
     };
 
     # THAI
-
     th_TH = th-th;
-    th-th = mkDictFromLibreofficeGit {
-      subdir = "th_TH";
-      shortName = "th-th";
+    th-th = mkDictFromLibreOfficeGit {
       shortDescription = "Thai";
-      dictFileName = "th_TH";
-      readmeFileName = "hyph_th_TH";
+      dictFilename = "th_TH";
     };
 
     # UKRAINIAN
-
     uk_UA = uk-ua;
-    uk-ua = mkDictFromLibreofficeGit {
-      subdir = "uk_UA";
-      shortName = "uk-ua";
+    uk-ua = mkDictFromLibreOfficeGit {
       shortDescription = "Ukrainian";
-      dictFileName = "uk_UA";
-      readmeFileName = "hyph_uk_UA";
+      dictFilename = "uk_UA";
     };
 
     # ZULU
-
     zu_ZA = zu-za;
-    zu-za = mkDictFromLibreofficeGitCustom {
-      subdir = "zu_ZA";
-      shortName = "zu-za";
+    zu-za = mkDictFromLibreOfficeGit {
       shortDescription = "Zulu";
-      dictFileName = "zu_ZA";
-      dictFilePath = "hyph_zu_ZA.dic";
-      # no readme file provided, leave empty
+      dictFilename = "zu_ZA";
+      embeddedReadme = true;
     };
 
+    # PLEASE KEEP THIS LIST IN ALPHABETICAL ORDER.
   };
 
 in
