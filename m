From: "EKHH" <90589480+ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell: add combined package
Date: Sat, 07 Nov 2026 23:18:01 +0000
Message-ID: <584738.patch.7d7571d8ce43@nixpkgs.nixlore.dev>
In-Reply-To: <584738@nixpkgs.nixlore.dev>
References: <584738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584738/commits/7d7571d8ce434b68a5dcd935113485563aee8abb
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 1593 +++++++++++----------
 1 file changed, 800 insertions(+), 793 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index fb04fbbb3382..43f847289b72 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -15,6 +15,7 @@
   perl,
   python3,
   hunspell,
+  symlinkJoin,
 }:
 
 let
@@ -376,946 +377,952 @@ let
       };
     };
 
-in
-rec {
+  allDicts = rec {
+    # ENGLISH
 
-  # ENGLISH
+    en_US = en-us;
+    en-us = mkDictFromWordlist {
+      shortName = "en-us";
+      shortDescription = "English (United States)";
+      srcFileName = "en_US";
+      dictFileName = "en_US";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_US-2026.02.25.zip";
+        hash = "sha256-rI5zMQ6VHYjFLCzyulTOrKNPhIaoFjCsinXcX5MRefk=";
+      };
+    };
 
-  en_US = en-us;
-  en-us = mkDictFromWordlist {
-    shortName = "en-us";
-    shortDescription = "English (United States)";
-    srcFileName = "en_US";
-    dictFileName = "en_US";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_US-2026.02.25.zip";
-      hash = "sha256-rI5zMQ6VHYjFLCzyulTOrKNPhIaoFjCsinXcX5MRefk=";
+    en_US-large = en-us-large;
+    en-us-large = mkDictFromWordlist {
+      shortName = "en-us-large";
+      shortDescription = "English (United States) Large";
+      srcFileName = "en_US-large";
+      dictFileName = "en_US";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_US-large-2026.02.25.zip";
+        hash = "sha256-BqtaKhLCkDPxAJiNOwpeU9ytQL8kc8y3gnBhnR2pkyE=";
+      };
     };
-  };
 
-  en_US-large = en-us-large;
-  en-us-large = mkDictFromWordlist {
-    shortName = "en-us-large";
-    shortDescription = "English (United States) Large";
-    srcFileName = "en_US-large";
-    dictFileName = "en_US";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_US-large-2026.02.25.zip";
-      hash = "sha256-BqtaKhLCkDPxAJiNOwpeU9ytQL8kc8y3gnBhnR2pkyE=";
+    en_CA = en-ca;
+    en-ca = mkDictFromWordlist {
+      shortName = "en-ca";
+      shortDescription = "English (Canada)";
+      srcFileName = "en_CA";
+      dictFileName = "en_CA";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_CA-2026.02.25.zip";
+        hash = "sha256-Kf4AUECMNWFPIr6oQzi0JWliyJ9e8l2sUDgyW8uG9CQ=";
+      };
     };
-  };
 
-  en_CA = en-ca;
-  en-ca = mkDictFromWordlist {
-    shortName = "en-ca";
-    shortDescription = "English (Canada)";
-    srcFileName = "en_CA";
-    dictFileName = "en_CA";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_CA-2026.02.25.zip";
-      hash = "sha256-Kf4AUECMNWFPIr6oQzi0JWliyJ9e8l2sUDgyW8uG9CQ=";
+    en_CA-large = en-ca-large;
+    en-ca-large = mkDictFromWordlist {
+      shortName = "en-ca-large";
+      shortDescription = "English (Canada) Large";
+      srcFileName = "en_CA-large";
+      dictFileName = "en_CA";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_CA-large-2026.02.25.zip";
+        hash = "sha256-tLe/SniF3hw1+hs6poMXIJr6WPBNYOigfhJGk0hcWeM=";
+      };
     };
-  };
 
-  en_CA-large = en-ca-large;
-  en-ca-large = mkDictFromWordlist {
-    shortName = "en-ca-large";
-    shortDescription = "English (Canada) Large";
-    srcFileName = "en_CA-large";
-    dictFileName = "en_CA";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_CA-large-2026.02.25.zip";
-      hash = "sha256-tLe/SniF3hw1+hs6poMXIJr6WPBNYOigfhJGk0hcWeM=";
+    en_AU = en-au;
+    en-au = mkDictFromWordlist {
+      shortName = "en-au";
+      shortDescription = "English (Australia)";
+      srcFileName = "en_AU";
+      dictFileName = "en_AU";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_AU-2026.02.25.zip";
+        hash = "sha256-+FRxWTuXRPZCmMAtB/ti1Ykmv4H7XkVS4rrGRb+kAeA=";
+      };
     };
-  };
 
-  en_AU = en-au;
-  en-au = mkDictFromWordlist {
-    shortName = "en-au";
-    shortDescription = "English (Australia)";
-    srcFileName = "en_AU";
-    dictFileName = "en_AU";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_AU-2026.02.25.zip";
-      hash = "sha256-+FRxWTuXRPZCmMAtB/ti1Ykmv4H7XkVS4rrGRb+kAeA=";
+    en_AU-large = en-au-large;
+    en-au-large = mkDictFromWordlist {
+      shortName = "en-au-large";
+      shortDescription = "English (Australia) Large";
+      srcFileName = "en_AU-large";
+      dictFileName = "en_AU";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_AU-large-2026.02.25.zip";
+        hash = "sha256-RqJliD0dAciJtxc7ocq64MqRWqQD1qL5PO5MxmEIfbQ=";
+      };
     };
-  };
 
-  en_AU-large = en-au-large;
-  en-au-large = mkDictFromWordlist {
-    shortName = "en-au-large";
-    shortDescription = "English (Australia) Large";
-    srcFileName = "en_AU-large";
-    dictFileName = "en_AU";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_AU-large-2026.02.25.zip";
-      hash = "sha256-RqJliD0dAciJtxc7ocq64MqRWqQD1qL5PO5MxmEIfbQ=";
+    en_GB-ise = en-gb-ise;
+    en-gb-ise = mkDictFromWordlist {
+      shortName = "en-gb-ise";
+      shortDescription = "English (United Kingdom, 'ise' ending)";
+      srcFileName = "en_GB-ise";
+      dictFileName = "en_GB";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_GB-ise-2026.02.25.zip";
+        hash = "sha256-1vu5GueCTFL7AvdNe8LNkJLxMPrsYPQjJqWUN/pyR6M=";
+      };
     };
-  };
 
-  en_GB-ise = en-gb-ise;
-  en-gb-ise = mkDictFromWordlist {
-    shortName = "en-gb-ise";
-    shortDescription = "English (United Kingdom, 'ise' ending)";
-    srcFileName = "en_GB-ise";
-    dictFileName = "en_GB";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_GB-ise-2026.02.25.zip";
-      hash = "sha256-1vu5GueCTFL7AvdNe8LNkJLxMPrsYPQjJqWUN/pyR6M=";
+    en_GB-ize = en-gb-ize;
+    en-gb-ize = mkDictFromWordlist {
+      shortName = "en-gb-ize";
+      shortDescription = "English (United Kingdom, 'ize' ending)";
+      srcFileName = "en_GB-ize";
+      dictFileName = "en_GB";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_GB-ize-2026.02.25.zip";
+        hash = "sha256-xb3ZL8HiHadQOTn+QTnzbyjwHBisNeL8kLUmobe/sJk=";
+      };
     };
-  };
 
-  en_GB-ize = en-gb-ize;
-  en-gb-ize = mkDictFromWordlist {
-    shortName = "en-gb-ize";
-    shortDescription = "English (United Kingdom, 'ize' ending)";
-    srcFileName = "en_GB-ize";
-    dictFileName = "en_GB";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_GB-ize-2026.02.25.zip";
-      hash = "sha256-xb3ZL8HiHadQOTn+QTnzbyjwHBisNeL8kLUmobe/sJk=";
+    en_GB-large = en-gb-large;
+    en-gb-large = mkDictFromWordlist {
+      shortName = "en-gb-large";
+      shortDescription = "English (United Kingdom) Large";
+      srcFileName = "en_GB-large";
+      dictFileName = "en_GB";
+      src = fetchurl {
+        url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_GB-large-2026.02.25.zip";
+        hash = "sha256-cEpJQ4o6nU8RzXbbQzprIwuc6HcO4T+ihwAFLEUX3cE=";
+      };
     };
-  };
 
-  en_GB-large = en-gb-large;
-  en-gb-large = mkDictFromWordlist {
-    shortName = "en-gb-large";
-    shortDescription = "English (United Kingdom) Large";
-    srcFileName = "en_GB-large";
-    dictFileName = "en_GB";
-    src = fetchurl {
-      url = "mirror://sourceforge/wordlist/speller/2026.02.25/hunspell-en_GB-large-2026.02.25.zip";
-      hash = "sha256-cEpJQ4o6nU8RzXbbQzprIwuc6HcO4T+ihwAFLEUX3cE=";
+    # SPANISH
+
+    es_ANY = es-any;
+    es-any = mkDictFromRla {
+      shortName = "es-any";
+      shortDescription = "Spanish (any variant)";
+      dictFileName = "es_ANY";
     };
-  };
 
-  # SPANISH
+    es_AR = es-ar;
+    es-ar = mkDictFromRla {
+      shortName = "es-ar";
+      shortDescription = "Spanish (Argentina)";
+      dictFileName = "es_AR";
+    };
 
-  es_ANY = es-any;
-  es-any = mkDictFromRla {
-    shortName = "es-any";
-    shortDescription = "Spanish (any variant)";
-    dictFileName = "es_ANY";
-  };
+    es_BO = es-bo;
+    es-bo = mkDictFromRla {
+      shortName = "es-bo";
+      shortDescription = "Spanish (Bolivia)";
+      dictFileName = "es_BO";
+    };
 
-  es_AR = es-ar;
-  es-ar = mkDictFromRla {
-    shortName = "es-ar";
-    shortDescription = "Spanish (Argentina)";
-    dictFileName = "es_AR";
-  };
+    es_CL = es-cl;
+    es-cl = mkDictFromRla {
+      shortName = "es-cl";
+      shortDescription = "Spanish (Chile)";
+      dictFileName = "es_CL";
+    };
 
-  es_BO = es-bo;
-  es-bo = mkDictFromRla {
-    shortName = "es-bo";
-    shortDescription = "Spanish (Bolivia)";
-    dictFileName = "es_BO";
-  };
+    es_CO = es-co;
+    es-co = mkDictFromRla {
+      shortName = "es-co";
+      shortDescription = "Spanish (Colombia)";
+      dictFileName = "es_CO";
+    };
 
-  es_CL = es-cl;
-  es-cl = mkDictFromRla {
-    shortName = "es-cl";
-    shortDescription = "Spanish (Chile)";
-    dictFileName = "es_CL";
-  };
+    es_CR = es-cr;
+    es-cr = mkDictFromRla {
+      shortName = "es-cr";
+      shortDescription = "Spanish (Costa Rica)";
+      dictFileName = "es_CR";
+    };
 
-  es_CO = es-co;
-  es-co = mkDictFromRla {
-    shortName = "es-co";
-    shortDescription = "Spanish (Colombia)";
-    dictFileName = "es_CO";
-  };
+    es_CU = es-cu;
+    es-cu = mkDictFromRla {
+      shortName = "es-cu";
+      shortDescription = "Spanish (Cuba)";
+      dictFileName = "es_CU";
+    };
 
-  es_CR = es-cr;
-  es-cr = mkDictFromRla {
-    shortName = "es-cr";
-    shortDescription = "Spanish (Costa Rica)";
-    dictFileName = "es_CR";
-  };
+    es_DO = es-do;
+    es-do = mkDictFromRla {
+      shortName = "es-do";
+      shortDescription = "Spanish (Dominican Republic)";
+      dictFileName = "es_DO";
+    };
 
-  es_CU = es-cu;
-  es-cu = mkDictFromRla {
-    shortName = "es-cu";
-    shortDescription = "Spanish (Cuba)";
-    dictFileName = "es_CU";
-  };
+    es_EC = es-ec;
+    es-ec = mkDictFromRla {
+      shortName = "es-ec";
+      shortDescription = "Spanish (Ecuador)";
+      dictFileName = "es_EC";
+    };
 
-  es_DO = es-do;
-  es-do = mkDictFromRla {
-    shortName = "es-do";
-    shortDescription = "Spanish (Dominican Republic)";
-    dictFileName = "es_DO";
-  };
+    es_ES = es-es;
+    es-es = mkDictFromRla {
+      shortName = "es-es";
+      shortDescription = "Spanish (Spain)";
+      dictFileName = "es_ES";
+    };
 
-  es_EC = es-ec;
-  es-ec = mkDictFromRla {
-    shortName = "es-ec";
-    shortDescription = "Spanish (Ecuador)";
-    dictFileName = "es_EC";
-  };
+    es_GT = es-gt;
+    es-gt = mkDictFromRla {
+      shortName = "es-gt";
+      shortDescription = "Spanish (Guatemala)";
+      dictFileName = "es_GT";
+    };
 
-  es_ES = es-es;
-  es-es = mkDictFromRla {
-    shortName = "es-es";
-    shortDescription = "Spanish (Spain)";
-    dictFileName = "es_ES";
-  };
+    es_HN = es-hn;
+    es-hn = mkDictFromRla {
+      shortName = "es-hn";
+      shortDescription = "Spanish (Honduras)";
+      dictFileName = "es_HN";
+    };
 
-  es_GT = es-gt;
-  es-gt = mkDictFromRla {
-    shortName = "es-gt";
-    shortDescription = "Spanish (Guatemala)";
-    dictFileName = "es_GT";
-  };
+    es_MX = es-mx;
+    es-mx = mkDictFromRla {
+      shortName = "es-mx";
+      shortDescription = "Spanish (Mexico)";
+      dictFileName = "es_MX";
+    };
 
-  es_HN = es-hn;
-  es-hn = mkDictFromRla {
-    shortName = "es-hn";
-    shortDescription = "Spanish (Honduras)";
-    dictFileName = "es_HN";
-  };
+    es_NI = es-ni;
+    es-ni = mkDictFromRla {
+      shortName = "es-ni";
+      shortDescription = "Spanish (Nicaragua)";
+      dictFileName = "es_NI";
+    };
 
-  es_MX = es-mx;
-  es-mx = mkDictFromRla {
-    shortName = "es-mx";
-    shortDescription = "Spanish (Mexico)";
-    dictFileName = "es_MX";
-  };
+    es_PA = es-pa;
+    es-pa = mkDictFromRla {
+      shortName = "es-pa";
+      shortDescription = "Spanish (Panama)";
+      dictFileName = "es_PA";
+    };
 
-  es_NI = es-ni;
-  es-ni = mkDictFromRla {
-    shortName = "es-ni";
-    shortDescription = "Spanish (Nicaragua)";
-    dictFileName = "es_NI";
-  };
+    es_PE = es-pe;
+    es-pe = mkDictFromRla {
+      shortName = "es-pe";
+      shortDescription = "Spanish (Peru)";
+      dictFileName = "es_PE";
+    };
 
-  es_PA = es-pa;
-  es-pa = mkDictFromRla {
-    shortName = "es-pa";
-    shortDescription = "Spanish (Panama)";
-    dictFileName = "es_PA";
-  };
+    es_PR = es-pr;
+    es-pr = mkDictFromRla {
+      shortName = "es-pr";
+      shortDescription = "Spanish (Puerto Rico)";
+      dictFileName = "es_PR";
+    };
 
-  es_PE = es-pe;
-  es-pe = mkDictFromRla {
-    shortName = "es-pe";
-    shortDescription = "Spanish (Peru)";
-    dictFileName = "es_PE";
-  };
+    es_PY = es-py;
+    es-py = mkDictFromRla {
+      shortName = "es-py";
+      shortDescription = "Spanish (Paraguay)";
+      dictFileName = "es_PY";
+    };
 
-  es_PR = es-pr;
-  es-pr = mkDictFromRla {
-    shortName = "es-pr";
-    shortDescription = "Spanish (Puerto Rico)";
-    dictFileName = "es_PR";
-  };
+    es_SV = es-sv;
+    es-sv = mkDictFromRla {
+      shortName = "es-sv";
+      shortDescription = "Spanish (El Salvador)";
+      dictFileName = "es_SV";
+    };
 
-  es_PY = es-py;
-  es-py = mkDictFromRla {
-    shortName = "es-py";
-    shortDescription = "Spanish (Paraguay)";
-    dictFileName = "es_PY";
-  };
+    es_UY = es-uy;
+    es-uy = mkDictFromRla {
+      shortName = "es-uy";
+      shortDescription = "Spanish (Uruguay)";
+      dictFileName = "es_UY";
+    };
 
-  es_SV = es-sv;
-  es-sv = mkDictFromRla {
-    shortName = "es-sv";
-    shortDescription = "Spanish (El Salvador)";
-    dictFileName = "es_SV";
-  };
+    es_VE = es-ve;
+    es-ve = mkDictFromRla {
+      shortName = "es-ve";
+      shortDescription = "Spanish (Venezuela)";
+      dictFileName = "es_VE";
+    };
 
-  es_UY = es-uy;
-  es-uy = mkDictFromRla {
-    shortName = "es-uy";
-    shortDescription = "Spanish (Uruguay)";
-    dictFileName = "es_UY";
-  };
+    # FRENCH
 
-  es_VE = es-ve;
-  es-ve = mkDictFromRla {
-    shortName = "es-ve";
-    shortDescription = "Spanish (Venezuela)";
-    dictFileName = "es_VE";
-  };
+    fr-any = mkDictFromDicollecte {
+      shortName = "fr-any";
+      dictFileName = "fr-toutesvariantes";
+      shortDescription = "French (any variant)";
+      longDescription = ''
+        Ce dictionnaire contient les nouvelles et les anciennes graphies des
+        mots concernés par la réforme de 1990.
+      '';
+    };
 
-  # FRENCH
+    fr-classique = mkDictFromDicollecte {
+      shortName = "fr-classique";
+      dictFileName = "fr-classique";
+      shortDescription = "French (classic)";
+      longDescription = ''
+        Ce dictionnaire est une extension du dictionnaire «Moderne» et propose
+        en sus des graphies alternatives, parfois encore très usitées, parfois
+        tombées en désuétude.
+      '';
+    };
 
-  fr-any = mkDictFromDicollecte {
-    shortName = "fr-any";
-    dictFileName = "fr-toutesvariantes";
-    shortDescription = "French (any variant)";
-    longDescription = ''
-      Ce dictionnaire contient les nouvelles et les anciennes graphies des
-      mots concernés par la réforme de 1990.
-    '';
-  };
+    fr-moderne = mkDictFromDicollecte {
+      shortName = "fr-moderne";
+      dictFileName = "fr-moderne";
+      shortDescription = "French (modern)";
+      longDescription = ''
+        Ce dictionnaire propose une sélection des graphies classiques et
+        réformées, suivant la lente évolution de l’orthographe actuelle. Ce
+        dictionnaire contient les graphies les moins polémiques de la réforme.
+      '';
+      isDefault = true;
+    };
 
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
+    fr-reforme1990 = mkDictFromDicollecte {
+      shortName = "fr-reforme1990";
+      dictFileName = "fr-reforme1990";
+      shortDescription = "French (1990 reform)";
+      longDescription = ''
+        Ce dictionnaire ne connaît que les graphies nouvelles des mots concernés
+        par la réforme de 1990.
+      '';
+    };
 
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
+    # ITALIAN
 
-  fr-reforme1990 = mkDictFromDicollecte {
-    shortName = "fr-reforme1990";
-    dictFileName = "fr-reforme1990";
-    shortDescription = "French (1990 reform)";
-    longDescription = ''
-      Ce dictionnaire ne connaît que les graphies nouvelles des mots concernés
-      par la réforme de 1990.
-    '';
-  };
+    it_IT = it-it;
+    it-it = mkDictFromLinguistico {
+      shortName = "it-it";
+      dictFileName = "it_IT";
+      shortDescription = "Hunspell dictionary for 'Italian (Italy)' from Linguistico";
+      src = fetchurl {
+        url = "mirror://sourceforge/linguistico/italiano_2_4_2007_09_01.zip";
+        sha256 = "0m9frz75fx456bczknay5i446gdcp1smm48lc0qfwzhz0j3zcdrd";
+      };
+    };
 
-  # ITALIAN
+    # BASQUE
+
+    eu_ES = eu-es;
+    eu-es = mkDictFromXuxen {
+      shortName = "eu-es";
+      dictFileName = "eu_ES";
+      shortDescription = "Basque (Xuxen 5)";
+      longDescription = ''
+        Itxura berritzeaz gain, testuak zuzentzen laguntzeko zenbait hobekuntza
+        egin dira Xuxen.eus-en. Lexikoari dagokionez, 18645 sarrera berri erantsi
+        ditugu, eta proposamenak egiteko sistema ere aldatu dugu. Esate baterako,
+        gaizki idatzitako hitz baten inguruko proposamenak eskuratzeko, euskaraz
+        idaztean egiten ditugun akats arruntenak hartu dira kontuan. Sistemak
+        ematen dituen proposamenak ordenatzeko, berriz, aipatutako irizpidea
+        erabiltzeaz gain, Internetetik automatikoki eskuratutako euskarazko corpus
+        bateko datuen arabera ordenatu daitezke emaitzak. Erabiltzaileak horrela
+        ordenatu nahi baditu proposamenak, hautatu egin behar du aukera hori
+        testu-kutxaren azpian dituen aukeren artean. Interesgarria da proposamenak
+        ordenatzeko irizpide hori, hala sistemak formarik erabilienak proposatuko
+        baitizkigu gutxiago erabiltzen direnen aurretik.
+      '';
+      srcs = [
+        (fetchurl {
+          url = "http://xuxen.eus/static/hunspell/eu_ES.aff";
+          sha256 = "12w2j6phzas2rdzc7f20jnk93sm59m2zzfdgxv6p8nvcvbrkmc02";
+        })
+        (fetchurl {
+          url = "http://xuxen.eus/static/hunspell/eu_ES.dic";
+          sha256 = "0lw193jr7ldvln5x5z9p21rz1by46h0say9whfcw2kxs9vprd5b3";
+        })
+      ];
+    };
+
+    # HUNGARIAN
 
-  it_IT = it-it;
-  it-it = mkDictFromLinguistico {
-    shortName = "it-it";
-    dictFileName = "it_IT";
-    shortDescription = "Hunspell dictionary for 'Italian (Italy)' from Linguistico";
-    src = fetchurl {
-      url = "mirror://sourceforge/linguistico/italiano_2_4_2007_09_01.zip";
-      sha256 = "0m9frz75fx456bczknay5i446gdcp1smm48lc0qfwzhz0j3zcdrd";
+    hu_HU = hu-hu;
+    hu-hu = mkDictFromLibreOffice {
+      shortName = "hu-hu";
+      dictFileName = "hu_HU";
+      shortDescription = "Hungarian (Hungary)";
+      license = with lib.licenses; [
+        mpl20
+        lgpl3
+      ];
     };
-  };
 
-  # BASQUE
-
-  eu_ES = eu-es;
-  eu-es = mkDictFromXuxen {
-    shortName = "eu-es";
-    dictFileName = "eu_ES";
-    shortDescription = "Basque (Xuxen 5)";
-    longDescription = ''
-      Itxura berritzeaz gain, testuak zuzentzen laguntzeko zenbait hobekuntza
-      egin dira Xuxen.eus-en. Lexikoari dagokionez, 18645 sarrera berri erantsi
-      ditugu, eta proposamenak egiteko sistema ere aldatu dugu. Esate baterako,
-      gaizki idatzitako hitz baten inguruko proposamenak eskuratzeko, euskaraz
-      idaztean egiten ditugun akats arruntenak hartu dira kontuan. Sistemak
-      ematen dituen proposamenak ordenatzeko, berriz, aipatutako irizpidea
-      erabiltzeaz gain, Internetetik automatikoki eskuratutako euskarazko corpus
-      bateko datuen arabera ordenatu daitezke emaitzak. Erabiltzaileak horrela
-      ordenatu nahi baditu proposamenak, hautatu egin behar du aukera hori
-      testu-kutxaren azpian dituen aukeren artean. Interesgarria da proposamenak
-      ordenatzeko irizpide hori, hala sistemak formarik erabilienak proposatuko
-      baitizkigu gutxiago erabiltzen direnen aurretik.
-    '';
-    srcs = [
-      (fetchurl {
-        url = "http://xuxen.eus/static/hunspell/eu_ES.aff";
-        sha256 = "12w2j6phzas2rdzc7f20jnk93sm59m2zzfdgxv6p8nvcvbrkmc02";
-      })
-      (fetchurl {
-        url = "http://xuxen.eus/static/hunspell/eu_ES.dic";
-        sha256 = "0lw193jr7ldvln5x5z9p21rz1by46h0say9whfcw2kxs9vprd5b3";
-      })
-    ];
-  };
+    # SWEDISH
 
-  # HUNGARIAN
-
-  hu_HU = hu-hu;
-  hu-hu = mkDictFromLibreOffice {
-    shortName = "hu-hu";
-    dictFileName = "hu_HU";
-    shortDescription = "Hungarian (Hungary)";
-    license = with lib.licenses; [
-      mpl20
-      lgpl3
-    ];
-  };
+    sv_SE = sv-se;
+    sv-se = mkDictFromDSSO {
+      shortName = "sv-se";
+      dictFileName = "sv_SE";
+      shortDescription = "Swedish (Sweden)";
+    };
 
-  # SWEDISH
+    # Finlandian Swedish (hello Linus Torvalds)
+    sv_FI = sv-fi;
+    sv-fi = mkDictFromDSSO {
+      shortName = "sv-fi";
+      dictFileName = "sv_FI";
+      shortDescription = "Swedish (Finland)";
+    };
 
-  sv_SE = sv-se;
-  sv-se = mkDictFromDSSO {
-    shortName = "sv-se";
-    dictFileName = "sv_SE";
-    shortDescription = "Swedish (Sweden)";
-  };
+    # ESTONIAN
 
-  # Finlandian Swedish (hello Linus Torvalds)
-  sv_FI = sv-fi;
-  sv-fi = mkDictFromDSSO {
-    shortName = "sv-fi";
-    dictFileName = "sv_FI";
-    shortDescription = "Swedish (Finland)";
-  };
+    et_EE = et-ee;
+    et-ee = mkDict rec {
+      pname = "hunspell-dict-et-ee";
+      name = pname;
+      version = "20030606";
 
-  # ESTONIAN
+      src = fetchzip {
+        url = "http://www.meso.ee/~jjpp/speller/ispell-et_${version}.tar.gz";
+        sha256 = "sha256-MVfKekzq2RKZONsz2Ey/xSRlh2bln46YO5UdGNkFdxk=";
+      };
 
-  et_EE = et-ee;
-  et-ee = mkDict rec {
-    pname = "hunspell-dict-et-ee";
-    name = pname;
-    version = "20030606";
+      dictFileName = "et_EE";
+      readmeFile = "README";
 
-    src = fetchzip {
-      url = "http://www.meso.ee/~jjpp/speller/ispell-et_${version}.tar.gz";
-      sha256 = "sha256-MVfKekzq2RKZONsz2Ey/xSRlh2bln46YO5UdGNkFdxk=";
+      preInstall = ''
+        mv latin-1/${dictFileName}.dic ./
+        mv latin-1/${dictFileName}.aff ./
+      '';
     };
 
-    dictFileName = "et_EE";
-    readmeFile = "README";
+    # GERMAN
 
-    preInstall = ''
-      mv latin-1/${dictFileName}.dic ./
-      mv latin-1/${dictFileName}.aff ./
-    '';
-  };
+    de_DE = de-de;
+    de-de = mkDictFromJ3e {
+      shortName = "de-de";
+      shortDescription = "German (Germany)";
+      dictFileName = "de_DE";
+    };
 
-  # GERMAN
+    de_AT = de-at;
+    de-at = mkDictFromJ3e {
+      shortName = "de-at";
+      shortDescription = "German (Austria)";
+      dictFileName = "de_AT";
+    };
 
-  de_DE = de-de;
-  de-de = mkDictFromJ3e {
-    shortName = "de-de";
-    shortDescription = "German (Germany)";
-    dictFileName = "de_DE";
-  };
+    de_CH = de-ch;
+    de-ch = mkDictFromJ3e {
+      shortName = "de-ch";
+      shortDescription = "German (Switzerland)";
+      dictFileName = "de_CH";
+    };
 
-  de_AT = de-at;
-  de-at = mkDictFromJ3e {
-    shortName = "de-at";
-    shortDescription = "German (Austria)";
-    dictFileName = "de_AT";
-  };
+    # UKRAINIAN
 
-  de_CH = de-ch;
-  de-ch = mkDictFromJ3e {
-    shortName = "de-ch";
-    shortDescription = "German (Switzerland)";
-    dictFileName = "de_CH";
-  };
+    uk_UA = uk-ua;
+    uk-ua = mkDict rec {
+      pname = "hunspell-dict-uk-ua";
+      version = "6.8.6";
+      _version = "1789839899";
 
-  # UKRAINIAN
+      src = fetchurl {
+        url = "https://extensions.libreoffice.org/assets/downloads/521/${_version}/dict-uk_UA-${version}.oxt";
+        hash = "sha256-V6ACnfsQy4HfRuDe1XpuHfCywOvJBGjkH0vMW5/OEFM=";
+      };
 
-  uk_UA = uk-ua;
-  uk-ua = mkDict rec {
-    pname = "hunspell-dict-uk-ua";
-    version = "6.8.6";
-    _version = "1789839899";
+      dictFileName = "uk_UA";
+      readmeFile = "README_uk_UA.txt";
+      nativeBuildInputs = [ unzip ];
+      unpackCmd = ''
+        unzip $src ${dictFileName}/{${dictFileName}.dic,${dictFileName}.aff,${readmeFile}}
+      '';
 
-    src = fetchurl {
-      url = "https://extensions.libreoffice.org/assets/downloads/521/${_version}/dict-uk_UA-${version}.oxt";
-      hash = "sha256-V6ACnfsQy4HfRuDe1XpuHfCywOvJBGjkH0vMW5/OEFM=";
+      meta = {
+        description = "Hunspell dictionary for Ukrainian (Ukraine) from LibreOffice";
+        homepage = "https://extensions.libreoffice.org/extensions/ukrainian-spelling-dictionary-and-thesaurus/";
+        license = lib.licenses.mpl20;
+        maintainers = with lib.maintainers; [ dywedir ];
+        platforms = lib.platforms.all;
+      };
     };
 
-    dictFileName = "uk_UA";
-    readmeFile = "README_uk_UA.txt";
-    nativeBuildInputs = [ unzip ];
-    unpackCmd = ''
-      unzip $src ${dictFileName}/{${dictFileName}.dic,${dictFileName}.aff,${readmeFile}}
-    '';
+    # UZBEK
+    uz_UZ = uz-uz;
+    uz-uz = mkDict rec {
+      pname = "hunspell-dict-uz-uz";
+      version = "0.1.0";
 
-    meta = {
-      description = "Hunspell dictionary for Ukrainian (Ukraine) from LibreOffice";
-      homepage = "https://extensions.libreoffice.org/extensions/ukrainian-spelling-dictionary-and-thesaurus/";
-      license = lib.licenses.mpl20;
-      maintainers = with lib.maintainers; [ dywedir ];
-      platforms = lib.platforms.all;
-    };
-  };
+      src = fetchFromGitHub {
+        owner = "uzbek-net";
+        repo = "uz-hunspell";
+        tag = version;
+        hash = "sha256-l3Ll+mKjAndEcBX6jxTVEyHkMzuQpPDj+2kY5qtwzh8=";
+      };
 
-  # UZBEK
-  uz_UZ = uz-uz;
-  uz-uz = mkDict rec {
-    pname = "hunspell-dict-uz-uz";
-    version = "0.1.0";
+      shortName = "uz-uz";
+      dictFileName = "uz_UZ";
+      readmeFile = "README.md";
 
-    src = fetchFromGitHub {
-      owner = "uzbek-net";
-      repo = "uz-hunspell";
-      tag = version;
-      hash = "sha256-l3Ll+mKjAndEcBX6jxTVEyHkMzuQpPDj+2kY5qtwzh8=";
+      meta = {
+        description = "Hunspell dictionary for Uzbek";
+        homepage = "https://github.com/uzbek-net/uz-hunspell";
+        license = with lib.licenses; [
+          gpl3Plus
+        ];
+        maintainers = with lib.maintainers; [
+          orzklv
+          shakhzodkudratov
+          bahrom04
+          bemeritus
+        ];
+      };
     };
 
-    shortName = "uz-uz";
-    dictFileName = "uz_UZ";
-    readmeFile = "README.md";
+    # RUSSIAN
 
-    meta = {
-      description = "Hunspell dictionary for Uzbek";
-      homepage = "https://github.com/uzbek-net/uz-hunspell";
+    ru_RU = ru-ru;
+    ru-ru = mkDictFromLibreOffice {
+      shortName = "ru-ru";
+      dictFileName = "ru_RU";
+      shortDescription = "Russian (Russian)";
       license = with lib.licenses; [
-        gpl3Plus
-      ];
-      maintainers = with lib.maintainers; [
-        orzklv
-        shakhzodkudratov
-        bahrom04
-        bemeritus
+        mpl20
+        lgpl3
       ];
     };
-  };
-
-  # RUSSIAN
-
-  ru_RU = ru-ru;
-  ru-ru = mkDictFromLibreOffice {
-    shortName = "ru-ru";
-    dictFileName = "ru_RU";
-    shortDescription = "Russian (Russian)";
-    license = with lib.licenses; [
-      mpl20
-      lgpl3
-    ];
-  };
 
-  ru_RU-mozilla = ru-ru-mozilla;
-  ru-ru-mozilla = mkDict {
-    pname = "hunspell-dict-ru-ru-mozilla";
-    version = "0-unstable-2026-05-30";
+    ru_RU-mozilla = ru-ru-mozilla;
+    ru-ru-mozilla = mkDict {
+      pname = "hunspell-dict-ru-ru-mozilla";
+      version = "0-unstable-2026-05-30";
 
-    src = fetchFromGitHub {
-      owner = "Goudron";
-      repo = "ru-spelling-dictionary";
-      rev = "43cc600462d8681bc6e92d1afb29874e2902ea9b";
-      hash = "sha256-EN/f5lbpBiyItEFcHTJbuwuJF3rghkB1f5T9G0a2tdk=";
-    };
+      src = fetchFromGitHub {
+        owner = "Goudron";
+        repo = "ru-spelling-dictionary";
+        rev = "43cc600462d8681bc6e92d1afb29874e2902ea9b";
+        hash = "sha256-EN/f5lbpBiyItEFcHTJbuwuJF3rghkB1f5T9G0a2tdk=";
+      };
 
-    dictFileName = "ru_RU";
-    readmeFile = "README.md";
+      dictFileName = "ru_RU";
+      readmeFile = "README.md";
 
-    meta = {
-      description = "Hunspell dictionary for Russian, updated version as used in Mozilla products";
-      homepage = "https://github.com/Goudron/ru-spelling-dictionary";
-      license = lib.licenses.mpl20;
+      meta = {
+        description = "Hunspell dictionary for Russian, updated version as used in Mozilla products";
+        homepage = "https://github.com/Goudron/ru-spelling-dictionary";
+        license = lib.licenses.mpl20;
+      };
     };
-  };
 
-  # CZECH
+    # CZECH
 
-  cs_CZ = cs-cz;
-  cs-cz = mkDictFromLibreOffice {
-    shortName = "cs-cz";
-    dictFileName = "cs_CZ";
-    shortDescription = "Czech (Czechia)";
-    readmeFile = "README_cs.txt";
-    license = lib.licenses.gpl2;
-  };
-
-  # SLOVAK
-
-  sk_SK = sk-sk;
-  sk-sk = mkDictFromLibreOffice {
-    shortName = "sk-sk";
-    dictFileName = "sk_SK";
-    shortDescription = "Slovak (Slovakia)";
-    readmeFile = "README_sk.txt";
-    license = with lib.licenses; [
-      gpl2
-      lgpl21
-      mpl11
-    ];
-  };
-
-  # DANISH
-
-  da_DK = da-dk;
-  da-dk = mkDict rec {
-    pname = "hunspell-dict-da-dk";
-    version = "2.5.189";
-
-    src = fetchurl {
-      url = "https://stavekontrolden.dk/dictionaries/da_DK/da_DK-${version}.oxt";
-      sha256 = "sha256:0i1cw0nfg24b0sg2yc3q7315ng5vc5245nvh0l1cndkn2c9z4978";
+    cs_CZ = cs-cz;
+    cs-cz = mkDictFromLibreOffice {
+      shortName = "cs-cz";
+      dictFileName = "cs_CZ";
+      shortDescription = "Czech (Czechia)";
+      readmeFile = "README_cs.txt";
+      license = lib.licenses.gpl2;
     };
 
-    shortName = "da-dk";
-    shortDescription = "Danish (Danmark)";
-    dictFileName = "da_DK";
-    readmeFile = "README_da_DK.txt";
-    nativeBuildInputs = [ unzip ];
-    unpackCmd = ''
-      unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile} -d ${dictFileName}
-    '';
+    # SLOVAK
 
-    meta = {
-      description = "Hunspell dictionary for Danish (Denmark) from Stavekontrolden";
-      homepage = "https://github.com/jeppebundsgaard/stavekontrolden";
+    sk_SK = sk-sk;
+    sk-sk = mkDictFromLibreOffice {
+      shortName = "sk-sk";
+      dictFileName = "sk_SK";
+      shortDescription = "Slovak (Slovakia)";
+      readmeFile = "README_sk.txt";
       license = with lib.licenses; [
-        gpl2Only
-        lgpl21Only
+        gpl2
+        lgpl21
         mpl11
       ];
-      maintainers = with lib.maintainers; [ louisdk1 ];
     };
-  };
 
-  # DUTCH
+    # DANISH
 
-  nl_NL = nl_nl;
-  nl_nl = mkDict rec {
-    pname = "hunspell-dict-nl-nl";
-    version = "2.20.19";
+    da_DK = da-dk;
+    da-dk = mkDict rec {
+      pname = "hunspell-dict-da-dk";
+      version = "2.5.189";
 
-    src = fetchFromGitHub {
-      owner = "OpenTaal";
-      repo = "opentaal-hunspell";
-      rev = version;
-      sha256 = "0jma8mmrncyzd77kxliyngs4z6z4769g3nh0a7xn2pd4s5y2xdpy";
-    };
-
-    preInstall = ''
-      mv nl.aff nl_NL.aff
-      mv nl.dic nl_NL.dic
-    '';
+      src = fetchurl {
+        url = "https://stavekontrolden.dk/dictionaries/da_DK/da_DK-${version}.oxt";
+        sha256 = "sha256:0i1cw0nfg24b0sg2yc3q7315ng5vc5245nvh0l1cndkn2c9z4978";
+      };
 
-    dictFileName = "nl_NL";
-    readmeFile = "README.md";
+      shortName = "da-dk";
+      shortDescription = "Danish (Danmark)";
+      dictFileName = "da_DK";
+      readmeFile = "README_da_DK.txt";
+      nativeBuildInputs = [ unzip ];
+      unpackCmd = ''
+        unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile} -d ${dictFileName}
+      '';
 
-    meta = {
-      description = "Hunspell dictionary for Dutch (Netherlands) from OpenTaal";
-      homepage = "https://www.opentaal.org/";
-      license =
-        with lib.licenses;
-        OR [
-          bsd3
-          cc-by-30
+      meta = {
+        description = "Hunspell dictionary for Danish (Denmark) from Stavekontrolden";
+        homepage = "https://github.com/jeppebundsgaard/stavekontrolden";
+        license = with lib.licenses; [
+          gpl2Only
+          lgpl21Only
+          mpl11
         ];
-      maintainers = with lib.maintainers; [ artturin ];
+        maintainers = with lib.maintainers; [ louisdk1 ];
+      };
     };
-  };
 
-  # HEBREW
+    # DUTCH
 
-  he_IL = he-il;
-  he-il = mkDictFromLibreOffice {
-    shortName = "he-il";
-    dictFileName = "he_IL";
-    shortDescription = "Hebrew (Israel)";
-    readmeFile = "README_he_IL.txt";
-    license = lib.licenses.agpl3Plus;
-  };
+    nl_NL = nl_nl;
+    nl_nl = mkDict rec {
+      pname = "hunspell-dict-nl-nl";
+      version = "2.20.19";
 
-  # THAI
-
-  th_TH = th-th;
-  th-th = mkDict {
-    pname = "hunspell-dict-th-th";
-    version = "0-unstable-2025-12-29";
-    dictFileName = "th_TH";
-    readmeFile = "README.md";
-    src = fetchFromGitHub {
-      owner = "SyafiqHadzir";
-      repo = "Hunspell-TH";
-      rev = "a23b0521438f2735dc73efaee61391c6106ae196";
-      sha256 = "sha256-fRHtglTVoUgeQ8v/+pBWxfk+EgZv/uAt9Ka6tK1GJgA=";
-    };
-    meta = {
-      description = "Hunspell dictionary for Central Thai (Thailand)";
-      homepage = "https://github.com/SyafiqHadzir/Hunspell-TH";
-      license = lib.licenses.gpl3;
-      maintainers = with lib.maintainers; [ toastal ]; # looking for a native speaker
-      platforms = lib.platforms.all;
-    };
-  };
+      src = fetchFromGitHub {
+        owner = "OpenTaal";
+        repo = "opentaal-hunspell";
+        rev = version;
+        sha256 = "0jma8mmrncyzd77kxliyngs4z6z4769g3nh0a7xn2pd4s5y2xdpy";
+      };
 
-  # INDONESIA
-
-  id_ID = id_id;
-  id_id = mkDictFromLibreOffice {
-    shortName = "id-id";
-    dictFileName = "id_ID";
-    sourceRoot = "id";
-    shortDescription = "Bahasa Indonesia (Indonesia)";
-    readmeFile = "README-dict.md";
-    license = with lib.licenses; [
-      lgpl21Only
-      lgpl3Only
-    ];
-  };
+      preInstall = ''
+        mv nl.aff nl_NL.aff
+        mv nl.dic nl_NL.dic
+      '';
 
-  # CROATIAN
-
-  hr_HR = hr-hr;
-  hr-hr = mkDictFromLibreOffice {
-    shortName = "hr-hr";
-    dictFileName = "hr_HR";
-    shortDescription = "Croatian (Croatia)";
-    readmeFile = "README_hr_HR.txt";
-    license = with lib.licenses; [
-      gpl2Only
-      lgpl21Only
-      mpl11
-    ];
-  };
+      dictFileName = "nl_NL";
+      readmeFile = "README.md";
 
-  # NORWEGIAN
+      meta = {
+        description = "Hunspell dictionary for Dutch (Netherlands) from OpenTaal";
+        homepage = "https://www.opentaal.org/";
+        license =
+          with lib.licenses;
+          OR [
+            bsd3
+            cc-by-30
+          ];
+        maintainers = with lib.maintainers; [ artturin ];
+      };
+    };
 
-  nb_NO = nb-no;
-  nb-no = mkDictFromLibreOffice {
-    shortName = "nb-no";
-    dictFileName = "nb_NO";
-    sourceRoot = "no";
-    readmeFile = "README_hyph_NO.txt";
-    shortDescription = "Norwegian Bokmål (Norway)";
-    license = lib.licenses.gpl2Only;
-  };
+    # HEBREW
 
-  nn_NO = nn-no;
-  nn-no = mkDictFromLibreOffice {
-    shortName = "nn-no";
-    dictFileName = "nn_NO";
-    sourceRoot = "no";
-    readmeFile = "README_hyph_NO.txt";
-    shortDescription = "Norwegian Nynorsk (Norway)";
-    license = lib.licenses.gpl2Only;
-  };
+    he_IL = he-il;
+    he-il = mkDictFromLibreOffice {
+      shortName = "he-il";
+      dictFileName = "he_IL";
+      shortDescription = "Hebrew (Israel)";
+      readmeFile = "README_he_IL.txt";
+      license = lib.licenses.agpl3Plus;
+    };
 
-  # TOKI PONA
+    # THAI
 
-  tok = mkDict rec {
-    pname = "hunspell-dict-tok";
-    version = "20220829";
-    dictFileName = "tok";
-    readmeFile = "README.en.adoc";
+    th_TH = th-th;
+    th-th = mkDict {
+      pname = "hunspell-dict-th-th";
+      version = "0-unstable-2025-12-29";
+      dictFileName = "th_TH";
+      readmeFile = "README.md";
+      src = fetchFromGitHub {
+        owner = "SyafiqHadzir";
+        repo = "Hunspell-TH";
+        rev = "a23b0521438f2735dc73efaee61391c6106ae196";
+        sha256 = "sha256-fRHtglTVoUgeQ8v/+pBWxfk+EgZv/uAt9Ka6tK1GJgA=";
+      };
+      meta = {
+        description = "Hunspell dictionary for Central Thai (Thailand)";
+        homepage = "https://github.com/SyafiqHadzir/Hunspell-TH";
+        license = lib.licenses.gpl3;
+        maintainers = with lib.maintainers; [ toastal ]; # looking for a native speaker
+        platforms = lib.platforms.all;
+      };
+    };
 
-    src = fetchzip {
-      url = "https://github.com/somasis/hunspell-tok/releases/download/${version}/hunspell-tok-${version}.tar.gz";
-      sha256 = "sha256-RiAODKXPUeIcf8IFcU6Tacehq5S8GYuPTuxEiN2CXD0=";
+    # INDONESIA
+
+    id_ID = id_id;
+    id_id = mkDictFromLibreOffice {
+      shortName = "id-id";
+      dictFileName = "id_ID";
+      sourceRoot = "id";
+      shortDescription = "Bahasa Indonesia (Indonesia)";
+      readmeFile = "README-dict.md";
+      license = with lib.licenses; [
+        lgpl21Only
+        lgpl3Only
+      ];
     };
 
-    dontBuild = true;
+    # CROATIAN
 
-    meta = {
-      description = "Hunspell dictionary for Toki Pona";
-      homepage = "https://github.com/somasis/hunspell-tok";
+    hr_HR = hr-hr;
+    hr-hr = mkDictFromLibreOffice {
+      shortName = "hr-hr";
+      dictFileName = "hr_HR";
+      shortDescription = "Croatian (Croatia)";
+      readmeFile = "README_hr_HR.txt";
       license = with lib.licenses; [
-        cc0
-        publicDomain
-        cc-by-sa-30
-        cc-by-sa-40
+        gpl2Only
+        lgpl21Only
+        mpl11
       ];
-      maintainers = with lib.maintainers; [ somasis ];
-      platforms = lib.platforms.all;
     };
-  };
 
-  # POLISH
-
-  pl_PL = pl-pl;
-  pl-pl = mkDictFromLibreOffice {
-    shortName = "pl-pl";
-    dictFileName = "pl_PL";
-    shortDescription = "Polish (Poland)";
-    readmeFile = "README_en.txt";
-    # the README doesn't specify versions of licenses :/
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-      mpl10
-      asl20
-      cc-by-sa-25
-    ];
-  };
+    # NORWEGIAN
 
-  # PORTUGUESE
+    nb_NO = nb-no;
+    nb-no = mkDictFromLibreOffice {
+      shortName = "nb-no";
+      dictFileName = "nb_NO";
+      sourceRoot = "no";
+      readmeFile = "README_hyph_NO.txt";
+      shortDescription = "Norwegian Bokmål (Norway)";
+      license = lib.licenses.gpl2Only;
+    };
 
-  pt_BR = pt-br;
-  pt-br = mkDictFromLibreOffice {
-    shortName = "pt-br";
-    dictFileName = "pt_BR";
-    shortDescription = "Portuguese (Brazil)";
-    readmeFile = "README_pt_BR.txt";
-    license = lib.licenses.lgpl3;
-  };
+    nn_NO = nn-no;
+    nn-no = mkDictFromLibreOffice {
+      shortName = "nn-no";
+      dictFileName = "nn_NO";
+      sourceRoot = "no";
+      readmeFile = "README_hyph_NO.txt";
+      shortDescription = "Norwegian Nynorsk (Norway)";
+      license = lib.licenses.gpl2Only;
+    };
 
-  pt_PT = pt-pt;
-  pt-pt = mkDictFromLibreOffice {
-    shortName = "pt-pt";
-    dictFileName = "pt_PT";
-    shortDescription = "Portuguese (Portugal)";
-    readmeFile = "README_pt_PT.txt";
-    license = with lib.licenses; [
-      gpl2
-      lgpl21
-      mpl11
-    ];
-  };
+    # TOKI PONA
 
-  # PERSIAN
-
-  fa_IR = fa-ir;
-  fa-ir = mkDict {
-    pname = "hunspell-dict-fa-ir";
-    version = "experimental-2022-09-04";
-    dictFileName = "fa-IR";
-    readmeFile = "README.md";
-    src = fetchFromGitHub {
-      owner = "b00f";
-      repo = "lilak";
-      rev = "1a80a8e5c9377ac424d29ef20be894e250bc9765";
-      hash = "sha256-xonnrclzgFEHdQ9g8ijm0bo9r5a5Y0va52NoJR5d8mo=";
-    };
-    nativeBuildInputs = [ python3 ];
-    buildPhase = ''
-      runHook preBuild
-      mkdir build
-      (cd src && python3 lilak.py)
-      mv build/* ./
-      # remove timestamp from file
-      sed -i 's/^\(## *File Version[^,]*\),.*/\1/' fa-IR.aff
-      runHook postBuild
-    '';
-    meta = {
-      description = "Hunspell dictionary for Persian (Iran)";
-      homepage = "https://github.com/b00f/lilak";
-      license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [ nix-julia ];
-      platforms = lib.platforms.all;
+    tok = mkDict rec {
+      pname = "hunspell-dict-tok";
+      version = "20220829";
+      dictFileName = "tok";
+      readmeFile = "README.en.adoc";
+
+      src = fetchzip {
+        url = "https://github.com/somasis/hunspell-tok/releases/download/${version}/hunspell-tok-${version}.tar.gz";
+        sha256 = "sha256-RiAODKXPUeIcf8IFcU6Tacehq5S8GYuPTuxEiN2CXD0=";
+      };
+
+      dontBuild = true;
+
+      meta = {
+        description = "Hunspell dictionary for Toki Pona";
+        homepage = "https://github.com/somasis/hunspell-tok";
+        license = with lib.licenses; [
+          cc0
+          publicDomain
+          cc-by-sa-30
+          cc-by-sa-40
+        ];
+        maintainers = with lib.maintainers; [ somasis ];
+        platforms = lib.platforms.all;
+      };
     };
-  };
 
-  # ROMANIAN
-  ro_RO = ro-ro;
-  ro-ro = mkDict rec {
-    pname = "hunspell-dict-ro-ro";
-    version = "3.3.10";
-    shortName = "ro-ro";
-    dictFileName = "ro_RO";
-    fileName = "${dictFileName}.${version}.zip";
-    shortDescription = "Romanian (Romania)";
-    readmeFile = "README";
-
-    src = fetchurl {
-      url = "mirror://sourceforge/rospell/${fileName}";
-      hash = "sha256-fxKNZOoGyeZxHDCxGMCv7vsBTY8zyS2szfRVq6LQRRk=";
-    };
-
-    nativeBuildInputs = [ unzip ];
-    unpackCmd = ''
-      unzip $src ${dictFileName}.aff ${dictFileName}.dic ${readmeFile} -d ${dictFileName}
-    '';
-
-    meta = {
-      description = "Hunspell dictionary for ${shortDescription} from rospell";
-      homepage = "https://sourceforge.net/projects/rospell/";
-      license = lib.licenses.gpl2Only;
-      maintainers = with lib.maintainers; [ Andy3153 ];
+    # POLISH
+
+    pl_PL = pl-pl;
+    pl-pl = mkDictFromLibreOffice {
+      shortName = "pl-pl";
+      dictFileName = "pl_PL";
+      shortDescription = "Polish (Poland)";
+      readmeFile = "README_en.txt";
+      # the README doesn't specify versions of licenses :/
+      license = with lib.licenses; [
+        gpl2Plus
+        lgpl2Plus
+        mpl10
+        asl20
+        cc-by-sa-25
+      ];
     };
-  };
 
-  # Turkish
-  tr_TR = tr-tr;
-  tr-tr = mkDict {
-    pname = "hunspell-dict-tr-tr";
-    version = "1.1.1";
+    # PORTUGUESE
+
+    pt_BR = pt-br;
+    pt-br = mkDictFromLibreOffice {
+      shortName = "pt-br";
+      dictFileName = "pt_BR";
+      shortDescription = "Portuguese (Brazil)";
+      readmeFile = "README_pt_BR.txt";
+      license = lib.licenses.lgpl3;
+    };
 
-    src = fetchFromGitHub {
-      owner = "tdd-ai";
-      repo = "hunspell-tr";
-      rev = "7302eca5f3652fe7ae3d3ec06c44697c97342b4e";
-      hash = "sha256-r/I5T/1e7gcp2XZ4UvnpFmWMTsNqLZSCbkqPcgC13PE=";
+    pt_PT = pt-pt;
+    pt-pt = mkDictFromLibreOffice {
+      shortName = "pt-pt";
+      dictFileName = "pt_PT";
+      shortDescription = "Portuguese (Portugal)";
+      readmeFile = "README_pt_PT.txt";
+      license = with lib.licenses; [
+        gpl2
+        lgpl21
+        mpl11
+      ];
     };
 
-    dictFileName = "tr_TR";
-    readmeFile = "README.md";
+    # PERSIAN
 
-    meta = {
-      description = "Hunspell dictionary for Turkish (Turkey) from tdd-ai";
-      homepage = "https://github.com/tdd-ai/hunspell-tr/";
-      license = lib.licenses.mpl20;
-      maintainers = with lib.maintainers; [ samemrecebi ];
-      platforms = lib.platforms.all;
+    fa_IR = fa-ir;
+    fa-ir = mkDict {
+      pname = "hunspell-dict-fa-ir";
+      version = "experimental-2022-09-04";
+      dictFileName = "fa-IR";
+      readmeFile = "README.md";
+      src = fetchFromGitHub {
+        owner = "b00f";
+        repo = "lilak";
+        rev = "1a80a8e5c9377ac424d29ef20be894e250bc9765";
+        hash = "sha256-xonnrclzgFEHdQ9g8ijm0bo9r5a5Y0va52NoJR5d8mo=";
+      };
+      nativeBuildInputs = [ python3 ];
+      buildPhase = ''
+        runHook preBuild
+        mkdir build
+        (cd src && python3 lilak.py)
+        mv build/* ./
+        # remove timestamp from file
+        sed -i 's/^\(## *File Version[^,]*\),.*/\1/' fa-IR.aff
+        runHook postBuild
+      '';
+      meta = {
+        description = "Hunspell dictionary for Persian (Iran)";
+        homepage = "https://github.com/b00f/lilak";
+        license = lib.licenses.asl20;
+        maintainers = with lib.maintainers; [ nix-julia ];
+        platforms = lib.platforms.all;
+      };
     };
-  };
 
-  # GREEK
-
-  el_GR = el-gr;
-  el-gr = mkDictFromLibreOffice {
-    shortName = "el-gr";
-    dictFileName = "el_GR";
-    shortDescription = "Greek (Greece)";
-    readmeFile = "README_el_GR.txt";
-    license = with lib.licenses; [
-      mpl11
-      gpl2
-      lgpl21
-    ];
-  };
+    # ROMANIAN
+    ro_RO = ro-ro;
+    ro-ro = mkDict rec {
+      pname = "hunspell-dict-ro-ro";
+      version = "3.3.10";
+      shortName = "ro-ro";
+      dictFileName = "ro_RO";
+      fileName = "${dictFileName}.${version}.zip";
+      shortDescription = "Romanian (Romania)";
+      readmeFile = "README";
 
-  # KOREAN
-  ko_KR = ko-kr;
-  ko-kr = mkDict rec {
-    pname = "hunspell-dict-ko-kr";
-    version = "0.7.94";
+      src = fetchurl {
+        url = "mirror://sourceforge/rospell/${fileName}";
+        hash = "sha256-fxKNZOoGyeZxHDCxGMCv7vsBTY8zyS2szfRVq6LQRRk=";
+      };
+
+      nativeBuildInputs = [ unzip ];
+      unpackCmd = ''
+        unzip $src ${dictFileName}.aff ${dictFileName}.dic ${readmeFile} -d ${dictFileName}
+      '';
 
-    src = fetchFromGitHub {
-      owner = "spellcheck-ko";
-      repo = "hunspell-dict-ko";
-      rev = version;
-      hash = "sha256-eHuNppqB536wHXftzDghpB3cM9CNFKW1z8f0SNkEiD8=";
+      meta = {
+        description = "Hunspell dictionary for ${shortDescription} from rospell";
+        homepage = "https://sourceforge.net/projects/rospell/";
+        license = lib.licenses.gpl2Only;
+        maintainers = with lib.maintainers; [ Andy3153 ];
+      };
     };
 
-    dictFileName = "ko_KR";
-    readmeFile = "README.md";
+    # Turkish
+    tr_TR = tr-tr;
+    tr-tr = mkDict {
+      pname = "hunspell-dict-tr-tr";
+      version = "1.1.1";
 
-    nativeBuildInputs = [ (python3.withPackages (ps: [ ps.pyyaml ])) ];
+      src = fetchFromGitHub {
+        owner = "tdd-ai";
+        repo = "hunspell-tr";
+        rev = "7302eca5f3652fe7ae3d3ec06c44697c97342b4e";
+        hash = "sha256-r/I5T/1e7gcp2XZ4UvnpFmWMTsNqLZSCbkqPcgC13PE=";
+      };
 
-    preInstall = ''
-      mv ko.aff ko_KR.aff
-      mv ko.dic ko_KR.dic
-    '';
+      dictFileName = "tr_TR";
+      readmeFile = "README.md";
 
-    meta = {
-      description = "Hunspell dictionary for Korean (South Korea)";
-      homepage = "https://github.com/spellcheck-ko/hunspell-dict-ko";
+      meta = {
+        description = "Hunspell dictionary for Turkish (Turkey) from tdd-ai";
+        homepage = "https://github.com/tdd-ai/hunspell-tr/";
+        license = lib.licenses.mpl20;
+        maintainers = with lib.maintainers; [ samemrecebi ];
+        platforms = lib.platforms.all;
+      };
+    };
+
+    # GREEK
+
+    el_GR = el-gr;
+    el-gr = mkDictFromLibreOffice {
+      shortName = "el-gr";
+      dictFileName = "el_GR";
+      shortDescription = "Greek (Greece)";
+      readmeFile = "README_el_GR.txt";
       license = with lib.licenses; [
-        gpl2Plus
-        lgpl21Plus
         mpl11
+        gpl2
+        lgpl21
       ];
-      maintainers = with lib.maintainers; [ honnip ];
     };
-  };
 
-  # According to https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes
-  # we should use `cy` for Cymraeg but it's cy_GB in Hunspell.
-  # WELSH / CYMRAEG
-  cy_GB = cy-gb;
-  cy-gb = mkDict rec {
-    pname = "hunspell-dict-cy-gb";
-    version = "25.03";
+    # KOREAN
+    ko_KR = ko-kr;
+    ko-kr = mkDict rec {
+      pname = "hunspell-dict-ko-kr";
+      version = "0.7.94";
+
+      src = fetchFromGitHub {
+        owner = "spellcheck-ko";
+        repo = "hunspell-dict-ko";
+        rev = version;
+        hash = "sha256-eHuNppqB536wHXftzDghpB3cM9CNFKW1z8f0SNkEiD8=";
+      };
+
+      dictFileName = "ko_KR";
+      readmeFile = "README.md";
 
-    src = fetchFromGitHub {
-      owner = "techiaith";
-      repo = "hunspell-cy";
-      tag = version;
-      hash = "sha256-T1p0LbCUTKN7xfogbI2RqxdONgcMxDpjjFW+dN8IGa4=";
+      nativeBuildInputs = [ (python3.withPackages (ps: [ ps.pyyaml ])) ];
+
+      preInstall = ''
+        mv ko.aff ko_KR.aff
+        mv ko.dic ko_KR.dic
+      '';
+
+      meta = {
+        description = "Hunspell dictionary for Korean (South Korea)";
+        homepage = "https://github.com/spellcheck-ko/hunspell-dict-ko";
+        license = with lib.licenses; [
+          gpl2Plus
+          lgpl21Plus
+          mpl11
+        ];
+        maintainers = with lib.maintainers; [ honnip ];
+      };
     };
 
-    shortName = "cy-GB";
-    dictFileName = "cy_GB";
-    readmeFile = "README.md";
+    # According to https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes
+    # we should use `cy` for Cymraeg but it's cy_GB in Hunspell.
+    # WELSH / CYMRAEG
+    cy_GB = cy-gb;
+    cy-gb = mkDict rec {
+      pname = "hunspell-dict-cy-gb";
+      version = "25.03";
 
-    meta = {
-      description = "Hunspell dictionary for Welsh (Cymraeg)";
-      homepage = "https://github.com/techiaith/hunspell-cy";
-      license = with lib.licenses; [
-        lgpl3
-      ];
-      maintainers = with lib.maintainers; [
-        fin-w
-      ];
+      src = fetchFromGitHub {
+        owner = "techiaith";
+        repo = "hunspell-cy";
+        tag = version;
+        hash = "sha256-T1p0LbCUTKN7xfogbI2RqxdONgcMxDpjjFW+dN8IGa4=";
+      };
+
+      shortName = "cy-GB";
+      dictFileName = "cy_GB";
+      readmeFile = "README.md";
+
+      meta = {
+        description = "Hunspell dictionary for Welsh (Cymraeg)";
+        homepage = "https://github.com/techiaith/hunspell-cy";
+        license = with lib.licenses; [
+          lgpl3
+        ];
+        maintainers = with lib.maintainers; [
+          fin-w
+        ];
+      };
     };
   };
+in
+allDicts
+// {
+  all = symlinkJoin {
+    name = "hunspell-dict-all";
+    paths = lib.unique (lib.attrValues allDicts);
+  };
 }
