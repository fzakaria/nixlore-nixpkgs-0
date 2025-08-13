From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyphen: add combined package
Date: Wed, 13 Aug 2025 21:06:07 +0000
Message-ID: <433492.patch.3030207ee869@nixpkgs.nixlore.dev>
In-Reply-To: <433492@nixpkgs.nixlore.dev>
References: <433492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433492/commits/3030207ee8698f3df75776e3f45ce45c20f4c0ee
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hyphen/dictionaries.nix         | 770 +++++++++---------
 1 file changed, 389 insertions(+), 381 deletions(-)

diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
index 28b36c8b2cc2..7714dc4e5956 100644
--- a/pkgs/development/libraries/hyphen/dictionaries.nix
+++ b/pkgs/development/libraries/hyphen/dictionaries.nix
@@ -6,6 +6,7 @@
   lib,
   fetchgit,
   fetchurl,
+  symlinkJoin,
 }:
 
 let
@@ -69,465 +70,472 @@ let
       readmeFilePath = if (readmeFileName != "") then "README_${readmeFileName}.txt" else "";
     };
 
-in
-rec {
+  dicts = rec {
 
-  # see https://wiki.documentfoundation.org/Development/Dictionaries
-  # for a list of available hyphenation dictionaries
+    # see https://wiki.documentfoundation.org/Development/Dictionaries
+    # for a list of available hyphenation dictionaries
 
-  # see https://github.com/LibreOffice/dictionaries
-  # for the sources and to find the names of the README files
+    # see https://github.com/LibreOffice/dictionaries
+    # for the sources and to find the names of the README files
 
-  # AFRIKAANS
+    # AFRIKAANS
 
-  af_ZA = af-za;
-  af-za = mkDictFromLibreofficeGit {
-    subdir = "af_ZA";
-    shortName = "af-za";
-    shortDescription = "Afrikaans";
-    dictFileName = "af_ZA";
-    readmeFileName = "af_ZA";
-  };
+    af_ZA = af-za;
+    af-za = mkDictFromLibreofficeGit {
+      subdir = "af_ZA";
+      shortName = "af-za";
+      shortDescription = "Afrikaans";
+      dictFileName = "af_ZA";
+      readmeFileName = "af_ZA";
+    };
 
-  # BELARUSSIAN
+    # BELARUSSIAN
 
-  be_BY = be-by;
-  be-by = mkDictFromLibreofficeGit {
-    subdir = "be_BY";
-    shortName = "be-by";
-    shortDescription = "Belarussian";
-    dictFileName = "be_BY";
-    readmeFileName = "be_BY";
-  };
+    be_BY = be-by;
+    be-by = mkDictFromLibreofficeGit {
+      subdir = "be_BY";
+      shortName = "be-by";
+      shortDescription = "Belarussian";
+      dictFileName = "be_BY";
+      readmeFileName = "be_BY";
+    };
 
-  # BULGARIAN
+    # BULGARIAN
 
-  bg_BG = bg-bg;
-  bg-bg = mkDictFromLibreofficeGit {
-    subdir = "bg_BG";
-    shortName = "bg-bg";
-    shortDescription = "Bulgarian";
-    dictFileName = "bg_BG";
-    readmeFileName = "hyph_bg_BG";
-  };
+    bg_BG = bg-bg;
+    bg-bg = mkDictFromLibreofficeGit {
+      subdir = "bg_BG";
+      shortName = "bg-bg";
+      shortDescription = "Bulgarian";
+      dictFileName = "bg_BG";
+      readmeFileName = "hyph_bg_BG";
+    };
 
-  # CATALAN
+    # CATALAN
 
-  ca_ES = ca-es;
-  ca-es = mkDictFromLibreofficeGitCustom {
-    subdir = "ca";
-    shortName = "ca-es";
-    shortDescription = "Catalan";
-    dictFilePath = "dictionaries/hyph_ca.dic";
-    readmeFilePath = "README_hyph_ca.txt";
-  };
+    ca_ES = ca-es;
+    ca-es = mkDictFromLibreofficeGitCustom {
+      subdir = "ca";
+      shortName = "ca-es";
+      shortDescription = "Catalan";
+      dictFilePath = "dictionaries/hyph_ca.dic";
+      readmeFilePath = "README_hyph_ca.txt";
+    };
 
-  # CZECH
+    # CZECH
 
-  cs_CZ = cs-cz;
-  cs-cz = mkDictFromLibreofficeGit {
-    subdir = "cs_CZ";
-    shortName = "cs-cz";
-    shortDescription = "Czech";
-    dictFileName = "cs_CZ";
-    readmeFileName = "cs";
-  };
+    cs_CZ = cs-cz;
+    cs-cz = mkDictFromLibreofficeGit {
+      subdir = "cs_CZ";
+      shortName = "cs-cz";
+      shortDescription = "Czech";
+      dictFileName = "cs_CZ";
+      readmeFileName = "cs";
+    };
 
-  # DANISH
+    # DANISH
 
-  da_DK = da-dk;
-  da-dk = mkDictFromLibreofficeGitCustom {
-    subdir = "da_DK";
-    shortName = "da-dk";
-    shortDescription = "Danish";
-    dictFilePath = "hyph_da_DK.dic";
-    readmeFilePath = "HYPH_da_DK_README.txt";
-  };
+    da_DK = da-dk;
+    da-dk = mkDictFromLibreofficeGitCustom {
+      subdir = "da_DK";
+      shortName = "da-dk";
+      shortDescription = "Danish";
+      dictFilePath = "hyph_da_DK.dic";
+      readmeFilePath = "HYPH_da_DK_README.txt";
+    };
 
-  # GERMAN
+    # GERMAN
 
-  de_DE = de-de;
-  de-de = mkDictFromLibreofficeGit {
-    subdir = "de";
-    shortName = "de-de";
-    shortDescription = "German (Germany)";
-    dictFileName = "de_DE";
-    readmeFileName = "hyph_de";
-  };
+    de_DE = de-de;
+    de-de = mkDictFromLibreofficeGit {
+      subdir = "de";
+      shortName = "de-de";
+      shortDescription = "German (Germany)";
+      dictFileName = "de_DE";
+      readmeFileName = "hyph_de";
+    };
 
-  de_AT = de-at;
-  de-at = mkDictFromLibreofficeGit {
-    subdir = "de";
-    shortName = "de-at";
-    shortDescription = "German (Austria)";
-    dictFileName = "de_AT";
-    readmeFileName = "hyph_de";
-  };
+    de_AT = de-at;
+    de-at = mkDictFromLibreofficeGit {
+      subdir = "de";
+      shortName = "de-at";
+      shortDescription = "German (Austria)";
+      dictFileName = "de_AT";
+      readmeFileName = "hyph_de";
+    };
 
-  de_CH = de-ch;
-  de-ch = mkDictFromLibreofficeGit {
-    subdir = "de";
-    shortName = "de-ch";
-    shortDescription = "German (Switzerland)";
-    dictFileName = "de_CH";
-    readmeFileName = "hyph_de";
-  };
+    de_CH = de-ch;
+    de-ch = mkDictFromLibreofficeGit {
+      subdir = "de";
+      shortName = "de-ch";
+      shortDescription = "German (Switzerland)";
+      dictFileName = "de_CH";
+      readmeFileName = "hyph_de";
+    };
 
-  # GREEK
+    # GREEK
 
-  el_GR = el-gr;
-  el-gr = mkDictFromLibreofficeGit {
-    subdir = "el_GR";
-    shortName = "el-gr";
-    shortDescription = "Greek";
-    dictFileName = "el_GR";
-    readmeFileName = "hyph_el_GR";
-  };
+    el_GR = el-gr;
+    el-gr = mkDictFromLibreofficeGit {
+      subdir = "el_GR";
+      shortName = "el-gr";
+      shortDescription = "Greek";
+      dictFileName = "el_GR";
+      readmeFileName = "hyph_el_GR";
+    };
 
-  # ENGLISH
+    # ENGLISH
 
-  en_GB = en-gb;
-  en-gb = mkDictFromLibreofficeGit {
-    subdir = "en";
-    shortName = "en-gb";
-    shortDescription = "English (Great Britain)";
-    dictFileName = "en_GB";
-    readmeFileName = "hyph_en_GB";
-  };
+    en_GB = en-gb;
+    en-gb = mkDictFromLibreofficeGit {
+      subdir = "en";
+      shortName = "en-gb";
+      shortDescription = "English (Great Britain)";
+      dictFileName = "en_GB";
+      readmeFileName = "hyph_en_GB";
+    };
 
-  en_US = en-us;
-  en-us = stdenv.mkDerivation {
-    nativeBuildInputs = hyphen.nativeBuildInputs;
-    version = hyphen.version;
-    pname = "hyphen-dict-en-us";
-    src = hyphen.src;
-    meta = {
-      inherit (hyphen.meta)
-        homepage
-        platforms
-        license
-        maintainers
-        ;
-      description = "Hyphen dictionary for English (United States)";
-    };
-    installPhase = ''
-      runHook preInstall
-      make install-hyphDATA
-      runHook postInstall
-    '';
-  };
+    en_US = en-us;
+    en-us = stdenv.mkDerivation {
+      nativeBuildInputs = hyphen.nativeBuildInputs;
+      version = hyphen.version;
+      pname = "hyphen-dict-en-us";
+      src = hyphen.src;
+      meta = {
+        inherit (hyphen.meta)
+          homepage
+          platforms
+          license
+          maintainers
+          ;
+        description = "Hyphen dictionary for English (United States)";
+      };
+      installPhase = ''
+        runHook preInstall
+        make install-hyphDATA
+        runHook postInstall
+      '';
+    };
 
-  # ESPERANTO
+    # ESPERANTO
 
-  eo = mkDictFromLibreofficeGitCustom {
-    subdir = "eo";
-    shortName = "eo";
-    shortDescription = "Esperanto";
-    dictFilePath = "hyph_eo.dic";
-    readmeFilePath = "desc_eo.txt";
-  };
+    eo = mkDictFromLibreofficeGitCustom {
+      subdir = "eo";
+      shortName = "eo";
+      shortDescription = "Esperanto";
+      dictFilePath = "hyph_eo.dic";
+      readmeFilePath = "desc_eo.txt";
+    };
 
-  # SPANISH
+    # SPANISH
 
-  es_ES = es-es;
-  es-es = mkDictFromLibreofficeGit {
-    subdir = "es";
-    shortName = "es-es";
-    shortDescription = "Spanish (Spain)";
-    dictFileName = "es";
-    readmeFileName = "hyph_es";
-  };
+    es_ES = es-es;
+    es-es = mkDictFromLibreofficeGit {
+      subdir = "es";
+      shortName = "es-es";
+      shortDescription = "Spanish (Spain)";
+      dictFileName = "es";
+      readmeFileName = "hyph_es";
+    };
 
-  # ESTONIAN
+    # ESTONIAN
 
-  et_EE = et-ee;
-  et-ee = mkDictFromLibreofficeGit {
-    subdir = "et_EE";
-    shortName = "et-ee";
-    shortDescription = "Estonian";
-    dictFileName = "et_EE";
-    readmeFileName = "hyph_et_EE";
-  };
+    et_EE = et-ee;
+    et-ee = mkDictFromLibreofficeGit {
+      subdir = "et_EE";
+      shortName = "et-ee";
+      shortDescription = "Estonian";
+      dictFileName = "et_EE";
+      readmeFileName = "hyph_et_EE";
+    };
 
-  # FRENCH
+    # FRENCH
 
-  fr_FR = fr-fr;
-  fr-fr = mkDictFromLibreofficeGit {
-    subdir = "fr_FR";
-    shortName = "fr-fr";
-    shortDescription = "French";
-    dictFileName = "fr";
-    readmeFileName = "hyph_fr";
-  };
+    fr_FR = fr-fr;
+    fr-fr = mkDictFromLibreofficeGit {
+      subdir = "fr_FR";
+      shortName = "fr-fr";
+      shortDescription = "French";
+      dictFileName = "fr";
+      readmeFileName = "hyph_fr";
+    };
 
-  # CROATIAN
+    # CROATIAN
 
-  hr_HR = hr-hr;
-  hr-hr = mkDictFromLibreofficeGit {
-    subdir = "hr_HR";
-    shortName = "hr-hr";
-    shortDescription = "Croatian";
-    dictFileName = "hr_HR";
-    readmeFileName = "hyph_hr_HR";
-  };
+    hr_HR = hr-hr;
+    hr-hr = mkDictFromLibreofficeGit {
+      subdir = "hr_HR";
+      shortName = "hr-hr";
+      shortDescription = "Croatian";
+      dictFileName = "hr_HR";
+      readmeFileName = "hyph_hr_HR";
+    };
 
-  # HUNGARIAN
+    # HUNGARIAN
 
-  hu_HU = hu-hu;
-  hu-hu = mkDictFromLibreofficeGit {
-    subdir = "hu_HU";
-    shortName = "hu-hu";
-    shortDescription = "Hungarian";
-    dictFileName = "hu_HU";
-    readmeFileName = "hyph_hu_HU";
-  };
+    hu_HU = hu-hu;
+    hu-hu = mkDictFromLibreofficeGit {
+      subdir = "hu_HU";
+      shortName = "hu-hu";
+      shortDescription = "Hungarian";
+      dictFileName = "hu_HU";
+      readmeFileName = "hyph_hu_HU";
+    };
 
-  # INDONESIAN
+    # INDONESIAN
 
-  id_ID = id-id;
-  id-id = mkDictFromLibreofficeGitCustom {
-    subdir = "id";
-    shortName = "id-id";
-    shortDescription = "Indonesian";
-    dictFilePath = "hyph_id_ID.dic";
-    readmeFilePath = "README-dict.adoc";
-  };
+    id_ID = id-id;
+    id-id = mkDictFromLibreofficeGitCustom {
+      subdir = "id";
+      shortName = "id-id";
+      shortDescription = "Indonesian";
+      dictFilePath = "hyph_id_ID.dic";
+      readmeFilePath = "README-dict.adoc";
+    };
 
-  # ITALIAN
+    # ITALIAN
 
-  it_IT = it-it;
-  it-it = mkDictFromLibreofficeGit {
-    subdir = "it_IT";
-    shortName = "it-it";
-    shortDescription = "Italian";
-    dictFileName = "it_IT";
-    readmeFileName = "hyph_it_IT";
-  };
+    it_IT = it-it;
+    it-it = mkDictFromLibreofficeGit {
+      subdir = "it_IT";
+      shortName = "it-it";
+      shortDescription = "Italian";
+      dictFileName = "it_IT";
+      readmeFileName = "hyph_it_IT";
+    };
 
-  # LITHUANIAN
+    # LITHUANIAN
 
-  lt_LT = lt-lt;
-  lt-lt = mkDictFromLibreofficeGitCustom {
-    subdir = "lt_LT";
-    shortName = "lt-lt";
-    shortDescription = "Lithuanian";
-    dictFilePath = "hyph_lt.dic";
-    readmeFilePath = "README_hyph";
-  };
+    lt_LT = lt-lt;
+    lt-lt = mkDictFromLibreofficeGitCustom {
+      subdir = "lt_LT";
+      shortName = "lt-lt";
+      shortDescription = "Lithuanian";
+      dictFilePath = "hyph_lt.dic";
+      readmeFilePath = "README_hyph";
+    };
 
-  # LATVIAN
+    # LATVIAN
 
-  lv_LV = lv-lv;
-  lv-lv = mkDictFromLibreofficeGit {
-    subdir = "lv_LV";
-    shortName = "lv-lv";
-    shortDescription = "Latvian";
-    dictFileName = "lv_LV";
-    readmeFileName = "hyph_lv_LV";
-  };
+    lv_LV = lv-lv;
+    lv-lv = mkDictFromLibreofficeGit {
+      subdir = "lv_LV";
+      shortName = "lv-lv";
+      shortDescription = "Latvian";
+      dictFileName = "lv_LV";
+      readmeFileName = "hyph_lv_LV";
+    };
 
-  # MONGOLIAN
+    # MONGOLIAN
 
-  mn_MN = mn-mn;
-  mn-mn = mkDictFromLibreofficeGit {
-    subdir = "mn_MN";
-    shortName = "mn-mn";
-    shortDescription = "Mongolian";
-    dictFileName = "mn_MN";
-    readmeFileName = "mn_MN";
-  };
+    mn_MN = mn-mn;
+    mn-mn = mkDictFromLibreofficeGit {
+      subdir = "mn_MN";
+      shortName = "mn-mn";
+      shortDescription = "Mongolian";
+      dictFileName = "mn_MN";
+      readmeFileName = "mn_MN";
+    };
 
-  # DUTCH
+    # DUTCH
 
-  nl_NL = nl-nl;
-  nl-nl = mkDictFromLibreofficeGit {
-    subdir = "nl_NL";
-    shortName = "nl-nl";
-    shortDescription = "Dutch";
-    dictFileName = "nl_NL";
-    readmeFileName = "NL";
-  };
+    nl_NL = nl-nl;
+    nl-nl = mkDictFromLibreofficeGit {
+      subdir = "nl_NL";
+      shortName = "nl-nl";
+      shortDescription = "Dutch";
+      dictFileName = "nl_NL";
+      readmeFileName = "NL";
+    };
 
-  # NORWEGIAN
+    # NORWEGIAN
 
-  nb_NO = nb-no;
-  nb-no = mkDictFromLibreofficeGit {
-    subdir = "no";
-    shortName = "nb-no";
-    shortDescription = "Norwegian (Bokmål)";
-    dictFileName = "nb_NO";
-    readmeFileName = "hyph_NO";
-  };
+    nb_NO = nb-no;
+    nb-no = mkDictFromLibreofficeGit {
+      subdir = "no";
+      shortName = "nb-no";
+      shortDescription = "Norwegian (Bokmål)";
+      dictFileName = "nb_NO";
+      readmeFileName = "hyph_NO";
+    };
 
-  nn_NO = nn-no;
-  nn-no = mkDictFromLibreofficeGit {
-    subdir = "no";
-    shortName = "nn-no";
-    shortDescription = "Norwegian (Nynorsk)";
-    dictFileName = "nn_NO";
-    readmeFileName = "hyph_NO";
-  };
+    nn_NO = nn-no;
+    nn-no = mkDictFromLibreofficeGit {
+      subdir = "no";
+      shortName = "nn-no";
+      shortDescription = "Norwegian (Nynorsk)";
+      dictFileName = "nn_NO";
+      readmeFileName = "hyph_NO";
+    };
 
-  # POLISH
+    # POLISH
 
-  pl_PL = pl-pl;
-  pl-pl = mkDictFromLibreofficeGit {
-    subdir = "pl_PL";
-    shortName = "pl-pl";
-    shortDescription = "Polish";
-    dictFileName = "pl_PL";
-    readmeFileName = "pl";
-  };
+    pl_PL = pl-pl;
+    pl-pl = mkDictFromLibreofficeGit {
+      subdir = "pl_PL";
+      shortName = "pl-pl";
+      shortDescription = "Polish";
+      dictFileName = "pl_PL";
+      readmeFileName = "pl";
+    };
 
-  # PORTUGUESE
+    # PORTUGUESE
 
-  pt_BR = pt-br;
-  pt-br = mkDictFromLibreofficeGit {
-    subdir = "pt_BR";
-    shortName = "pt-br";
-    shortDescription = "Portuguese (Brazil)";
-    dictFileName = "pt_BR";
-    readmeFileName = "hyph_pt_BR";
-  };
+    pt_BR = pt-br;
+    pt-br = mkDictFromLibreofficeGit {
+      subdir = "pt_BR";
+      shortName = "pt-br";
+      shortDescription = "Portuguese (Brazil)";
+      dictFileName = "pt_BR";
+      readmeFileName = "hyph_pt_BR";
+    };
 
-  pt_PT = pt-pt;
-  pt-pt = mkDictFromLibreofficeGit {
-    subdir = "pt_PT";
-    shortName = "pt-pt";
-    shortDescription = "Portuguese (Portugal)";
-    dictFileName = "pt_PT";
-    readmeFileName = "hyph_pt_PT";
-  };
+    pt_PT = pt-pt;
+    pt-pt = mkDictFromLibreofficeGit {
+      subdir = "pt_PT";
+      shortName = "pt-pt";
+      shortDescription = "Portuguese (Portugal)";
+      dictFileName = "pt_PT";
+      readmeFileName = "hyph_pt_PT";
+    };
 
-  # ROMANIAN
+    # ROMANIAN
 
-  ro_RO = ro-ro;
-  ro-ro = mkDictFromLibreofficeGit {
-    subdir = "ro";
-    shortName = "ro-ro";
-    shortDescription = "Romanian";
-    dictFileName = "ro_RO";
-    readmeFileName = "RO";
-  };
+    ro_RO = ro-ro;
+    ro-ro = mkDictFromLibreofficeGit {
+      subdir = "ro";
+      shortName = "ro-ro";
+      shortDescription = "Romanian";
+      dictFileName = "ro_RO";
+      readmeFileName = "RO";
+    };
 
-  # RUSSIAN
+    # RUSSIAN
 
-  ru_RU = ru-ru;
-  ru-ru = mkDictFromLibreofficeGit {
-    subdir = "ru_RU";
-    shortName = "ru-ru";
-    shortDescription = "Russian (Russia)";
-    dictFileName = "ru_RU";
-    readmeFileName = "ru_RU";
-  };
+    ru_RU = ru-ru;
+    ru-ru = mkDictFromLibreofficeGit {
+      subdir = "ru_RU";
+      shortName = "ru-ru";
+      shortDescription = "Russian (Russia)";
+      dictFileName = "ru_RU";
+      readmeFileName = "ru_RU";
+    };
 
-  # SLOVAK
+    # SLOVAK
 
-  sk_SK = sk-sk;
-  sk-sk = mkDictFromLibreofficeGit {
-    subdir = "sk_SK";
-    shortName = "sk-sk";
-    shortDescription = "Slovak";
-    dictFileName = "sk_SK";
-    readmeFileName = "sk";
-  };
+    sk_SK = sk-sk;
+    sk-sk = mkDictFromLibreofficeGit {
+      subdir = "sk_SK";
+      shortName = "sk-sk";
+      shortDescription = "Slovak";
+      dictFileName = "sk_SK";
+      readmeFileName = "sk";
+    };
 
-  # SLOVENIAN
+    # SLOVENIAN
 
-  sl_SI = sl-si;
-  sl-si = mkDictFromLibreofficeGit {
-    subdir = "sl_SI";
-    shortName = "sl-si";
-    shortDescription = "Slovenian";
-    dictFileName = "sl_SI";
-    readmeFileName = "hyph_sl_SI";
-  };
+    sl_SI = sl-si;
+    sl-si = mkDictFromLibreofficeGit {
+      subdir = "sl_SI";
+      shortName = "sl-si";
+      shortDescription = "Slovenian";
+      dictFileName = "sl_SI";
+      readmeFileName = "hyph_sl_SI";
+    };
 
-  # ALBANIAN
+    # ALBANIAN
 
-  sq_AL = sq-al;
-  sq-al = mkDictFromLibreofficeGit {
-    subdir = "sq_AL";
-    shortName = "sq-al";
-    shortDescription = "Albanian";
-    dictFileName = "sq_AL";
-    readmeFileName = "hyph_sq_AL";
-  };
+    sq_AL = sq-al;
+    sq-al = mkDictFromLibreofficeGit {
+      subdir = "sq_AL";
+      shortName = "sq-al";
+      shortDescription = "Albanian";
+      dictFileName = "sq_AL";
+      readmeFileName = "hyph_sq_AL";
+    };
 
-  # SERBIAN
+    # SERBIAN
 
-  sr_SR = sr-sr;
-  sr-sr = mkDictFromLibreofficeGitCustom {
-    subdir = "sr";
-    shortName = "sr-sr";
-    shortDescription = "Serbian (Cyrillic)";
-    dictFilePath = "hyph_sr.dic";
-    readmeFilePath = "README.txt";
-  };
+    sr_SR = sr-sr;
+    sr-sr = mkDictFromLibreofficeGitCustom {
+      subdir = "sr";
+      shortName = "sr-sr";
+      shortDescription = "Serbian (Cyrillic)";
+      dictFilePath = "hyph_sr.dic";
+      readmeFilePath = "README.txt";
+    };
 
-  sr_SR_LATN = sr-sr-latn;
-  sr-sr-latn = mkDictFromLibreofficeGitCustom {
-    subdir = "sr";
-    shortName = "sr-sr-latn";
-    shortDescription = "Serbian (Latin)";
-    dictFilePath = "hyph_sr-Latn.dic";
-    readmeFilePath = "README.txt";
-  };
+    sr_SR_LATN = sr-sr-latn;
+    sr-sr-latn = mkDictFromLibreofficeGitCustom {
+      subdir = "sr";
+      shortName = "sr-sr-latn";
+      shortDescription = "Serbian (Latin)";
+      dictFilePath = "hyph_sr-Latn.dic";
+      readmeFilePath = "README.txt";
+    };
 
-  # SWEDISH
+    # SWEDISH
 
-  sv_SE = sv-se;
-  sv-se = mkDictFromLibreofficeGit {
-    subdir = "sv_SE";
-    shortName = "sv-se";
-    shortDescription = "Swedish";
-    dictFileName = "sv";
-    readmeFileName = "hyph_sv";
-  };
+    sv_SE = sv-se;
+    sv-se = mkDictFromLibreofficeGit {
+      subdir = "sv_SE";
+      shortName = "sv-se";
+      shortDescription = "Swedish";
+      dictFileName = "sv";
+      readmeFileName = "hyph_sv";
+    };
 
-  # TELUGU
+    # TELUGU
 
-  te_IN = te-in;
-  te-in = mkDictFromLibreofficeGit {
-    subdir = "te_IN";
-    shortName = "te-in";
-    shortDescription = "Telugu";
-    dictFileName = "te_IN";
-    readmeFileName = "hyph_te_IN";
-  };
+    te_IN = te-in;
+    te-in = mkDictFromLibreofficeGit {
+      subdir = "te_IN";
+      shortName = "te-in";
+      shortDescription = "Telugu";
+      dictFileName = "te_IN";
+      readmeFileName = "hyph_te_IN";
+    };
 
-  # THAI
+    # THAI
 
-  th_TH = th-th;
-  th-th = mkDictFromLibreofficeGit {
-    subdir = "th_TH";
-    shortName = "th-th";
-    shortDescription = "Thai";
-    dictFileName = "th_TH";
-    readmeFileName = "hyph_th_TH";
-  };
+    th_TH = th-th;
+    th-th = mkDictFromLibreofficeGit {
+      subdir = "th_TH";
+      shortName = "th-th";
+      shortDescription = "Thai";
+      dictFileName = "th_TH";
+      readmeFileName = "hyph_th_TH";
+    };
 
-  # UKRAINIAN
+    # UKRAINIAN
 
-  uk_UA = uk-ua;
-  uk-ua = mkDictFromLibreofficeGit {
-    subdir = "uk_UA";
-    shortName = "uk-ua";
-    shortDescription = "Ukrainian";
-    dictFileName = "uk_UA";
-    readmeFileName = "hyph_uk_UA";
-  };
+    uk_UA = uk-ua;
+    uk-ua = mkDictFromLibreofficeGit {
+      subdir = "uk_UA";
+      shortName = "uk-ua";
+      shortDescription = "Ukrainian";
+      dictFileName = "uk_UA";
+      readmeFileName = "hyph_uk_UA";
+    };
 
-  # ZULU
+    # ZULU
+
+    zu_ZA = zu-za;
+    zu-za = mkDictFromLibreofficeGitCustom {
+      subdir = "zu_ZA";
+      shortName = "zu-za";
+      shortDescription = "Zulu";
+      dictFilePath = "hyph_zu_ZA.dic";
+      # no readme file provided, leave empty
+    };
 
-  zu_ZA = zu-za;
-  zu-za = mkDictFromLibreofficeGitCustom {
-    subdir = "zu_ZA";
-    shortName = "zu-za";
-    shortDescription = "Zulu";
-    dictFilePath = "hyph_zu_ZA.dic";
-    # no readme file provided, leave empty
   };
 
+in
+dicts
+// {
+  all = symlinkJoin {
+    name = "hyphen-all";
+    paths = lib.unique (lib.attrValues dicts);
+  };
 }
-
