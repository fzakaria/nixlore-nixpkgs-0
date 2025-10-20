From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] hunspellDicts: mkDict to fixed-point args
Date: Mon, 20 Oct 2025 18:38:49 +0000
Message-ID: <453947.patch.b9b41dc8bfc0@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/b9b41dc8bfc01951869a8e3a2ef9ca331117a01c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 155 +++++++++++-----------
 1 file changed, 77 insertions(+), 78 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index af42d645eb4f..b5443ff33ee7 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -61,7 +61,7 @@ let
       shortDescription,
       dictFileName,
     }:
-    mkDict rec {
+    mkDict (finalAttrs: {
       inherit dictFileName;
       version = "2.5";
       pname = "hunspell-dict-${shortName}-rla";
@@ -69,8 +69,8 @@ let
       src = fetchFromGitHub {
         owner = "sbosio";
         repo = "rla-es";
-        rev = "v${version}";
-        sha256 = "sha256-oGnxOGHzDogzUMZESydIxRTbq9Dmd03flwHx16AK1yk=";
+        rev = "v${finalAttrs.version}";
+        hash = "sha256-oGnxOGHzDogzUMZESydIxRTbq9Dmd03flwHx16AK1yk=";
       };
       meta = {
         description = "Hunspell dictionary for ${shortDescription} from rla";
@@ -100,11 +100,11 @@ let
       '';
       buildPhase = ''
         cd ortograf/herramientas
-        bash -x ./make_dict.sh -l ${dictFileName} -2
-        unzip ${dictFileName}.zip \
-          ${dictFileName}.dic ${dictFileName}.aff ${readmeFile}
+        bash -x ./make_dict.sh -l ${finalAttrs.dictFileName} -2
+        unzip ${finalAttrs.dictFileName}.zip \
+          ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
       '';
-    };
+    });
 
   mkDictFromDSSO =
     {
@@ -112,17 +112,17 @@ let
       shortDescription,
       dictFileName,
     }:
-    mkDict rec {
+    mkDict (finalAttrs: {
       inherit dictFileName;
       version = "2.40";
       # Should really use a string function or something
       _version = "2-40";
       pname = "hunspell-dict-${shortName}-dsso";
-      _name = "ooo_swedish_dict_${_version}";
+      _name = "ooo_swedish_dict_${finalAttrs._version}";
       readmeFile = "LICENSE_en_US.txt";
       src = fetchurl {
-        url = "https://extensions.libreoffice.org/extensions/swedish-spelling-dictionary-den-stora-svenska-ordlistan/${version}/@@download/file/${_name}.oxt";
-        sha256 = "b982881cc75f5c4af1199535bd4735ee476bdc48edf63e3f05fb4f715654a7bc";
+        url = "https://extensions.libreoffice.org/extensions/swedish-spelling-dictionary-den-stora-svenska-ordlistan/${finalAttrs.version}/@@download/file/${finalAttrs._name}.oxt";
+        hash = "sha256-uYKIHMdfXErxGZU1vUc17kdr3Ejt9j4/BftPcVZUp7w=";
       };
       meta = {
         longDescription = ''
@@ -137,22 +137,22 @@ let
       nativeBuildInputs = [ unzip ];
       sourceRoot = ".";
       unpackCmd = ''
-        unzip $src dictionaries/${dictFileName}.dic dictionaries/${dictFileName}.aff $readmeFile
+        unzip $src dictionaries/${finalAttrs.dictFileName}.dic dictionaries/${finalAttrs.dictFileName}.aff $readmeFile
       '';
       installPhase = ''
         # hunspell dicts
         install -dm755 "$out/share/hunspell"
-        install -m644 dictionaries/${dictFileName}.dic "$out/share/hunspell/"
-        install -m644 dictionaries/${dictFileName}.aff "$out/share/hunspell/"
+        install -m644 dictionaries/${finalAttrs.dictFileName}.dic "$out/share/hunspell/"
+        install -m644 dictionaries/${finalAttrs.dictFileName}.aff "$out/share/hunspell/"
         # myspell dicts symlinks
         install -dm755 "$out/share/myspell/dicts"
-        ln -sv "$out/share/hunspell/${dictFileName}.dic" "$out/share/myspell/dicts/"
-        ln -sv "$out/share/hunspell/${dictFileName}.aff" "$out/share/myspell/dicts/"
+        ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.dic" "$out/share/myspell/dicts/"
+        ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.aff" "$out/share/myspell/dicts/"
         # docs
         install -dm755 "$out/share/doc"
-        install -m644 ${readmeFile} $out/share/doc/${pname}.txt
+        install -m644 ${finalAttrs.readmeFile} $out/share/doc/${finalAttrs.pname}.txt
       '';
-    };
+    });
 
   mkDictFromDicollecte =
     {
@@ -162,14 +162,14 @@ let
       dictFileName,
       isDefault ? false,
     }:
-    mkDict rec {
+    mkDict (finalAttrs: {
       inherit dictFileName;
       version = "5.3";
       pname = "hunspell-dict-${shortName}-dicollecte";
       readmeFile = "README_dict_fr.txt";
       src = fetchurl {
-        url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${version}.zip";
-        sha256 = "0ca7084jm7zb1ikwzh1frvpb97jn27i7a5d48288h2qlfp068ik0";
+        url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${finalAttrs.version}.zip";
+        hash = "sha256-YEZkwHUUC4iQQKQVdeIRVp607s4uwM9nDOufKgkCRzE=";
       };
       meta = {
         inherit longDescription;
@@ -182,15 +182,15 @@ let
       nativeBuildInputs = [ unzip ];
       sourceRoot = ".";
       unpackCmd = ''
-        unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile}
+        unzip $src ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
       '';
       postInstall = lib.optionalString isDefault ''
         for ext in aff dic; do
-          ln -sv $out/share/hunspell/${dictFileName}.$ext $out/share/hunspell/fr_FR.$ext
-          ln -sv $out/share/myspell/dicts/${dictFileName}.$ext $out/share/myspell/dicts/fr_FR.$ext
+          ln -sv $out/share/hunspell/${finalAttrs.dictFileName}.$ext $out/share/hunspell/fr_FR.$ext
+          ln -sv $out/share/myspell/dicts/${finalAttrs.dictFileName}.$ext $out/share/myspell/dicts/fr_FR.$ext
         done
       '';
-    };
+    });
 
   mkDictFromWordlist =
     {
@@ -200,12 +200,12 @@ let
       dictFileName,
       src,
     }:
-    mkDict rec {
+    mkDict (finalAttrs: {
       inherit src srcFileName dictFileName;
       version = "2018.04.16";
       pname = "hunspell-dict-${shortName}-wordlist";
-      srcReadmeFile = "README_" + srcFileName + ".txt";
-      readmeFile = "README_" + dictFileName + ".txt";
+      srcReadmeFile = "README_" + finalAttrs.srcFileName + ".txt";
+      readmeFile = "README_" + finalAttrs.dictFileName + ".txt";
       meta = {
         description = "Hunspell dictionary for ${shortDescription} from Wordlist";
         homepage = "http://wordlist.aspell.net/";
@@ -216,14 +216,14 @@ let
       nativeBuildInputs = [ unzip ];
       sourceRoot = ".";
       unpackCmd = ''
-        unzip $src ${srcFileName}.dic ${srcFileName}.aff ${srcReadmeFile}
+        unzip $src ${finalAttrs.srcFileName}.dic ${finalAttrs.srcFileName}.aff ${finalAttrs.srcReadmeFile}
       '';
       postUnpack = ''
-        mv ${srcFileName}.dic ${dictFileName}.dic || true
-        mv ${srcFileName}.aff ${dictFileName}.aff || true
-        mv ${srcReadmeFile} ${readmeFile}         || true
+        mv ${finalAttrs.srcFileName}.dic ${finalAttrs.dictFileName}.dic || true
+        mv ${finalAttrs.srcFileName}.aff ${finalAttrs.dictFileName}.aff || true
+        mv ${finalAttrs.srcReadmeFile} ${finalAttrs.readmeFile}         || true
       '';
-    };
+    });
 
   mkDictFromLinguistico =
     {
@@ -232,11 +232,11 @@ let
       dictFileName,
       src,
     }:
-    mkDict rec {
+    mkDict (finalAttrs: {
       inherit src dictFileName;
       version = "2.4";
       pname = "hunspell-dict-${shortName}-linguistico";
-      readmeFile = dictFileName + "_README.txt";
+      readmeFile = finalAttrs.dictFileName + "_README.txt";
       meta = {
         description = "Hunspell dictionary for ${shortDescription}";
         homepage = "https://sourceforge.net/projects/linguistico/";
@@ -248,12 +248,12 @@ let
       sourceRoot = ".";
       prePatch = ''
         # Fix dic file empty lines (FS#22275)
-        sed '/^\/$/d' -i ${dictFileName}.dic
+        sed '/^\/$/d' -i ${finalAttrs.dictFileName}.dic
       '';
       unpackCmd = ''
-        unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile}
+        unzip $src ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
       '';
-    };
+    });
 
   mkDictFromXuxen =
     {
@@ -350,15 +350,15 @@ let
       readmeFile ? "README_${dictFileName}.txt",
       sourceRoot ? dictFileName,
     }:
-    mkDict rec {
+    mkDict (finalAttrs: {
       pname = "hunspell-dict-${shortName}-libreoffice";
       version = "6.3.0.4";
       inherit dictFileName readmeFile;
       src = fetchFromGitHub {
         owner = "LibreOffice";
         repo = "dictionaries";
-        rev = "libreoffice-${version}";
-        sha256 = "14z4b0grn7cw8l9s7sl6cgapbpwhn1b3gwc3kn6b0k4zl3dq7y63";
+        rev = "libreoffice-${finalAttrs.version}";
+        hash = "sha256-w/iD26CfTLCMnYPxN1awkN911WOG6qMTRZwdmx9Y5JM=";
       };
       buildPhase = ''
         cp -a ${sourceRoot}/* .
@@ -370,7 +370,7 @@ let
         maintainers = with lib.maintainers; [ vlaci ];
         platforms = lib.platforms.all;
       };
-    };
+    });
 
 in
 rec {
@@ -758,24 +758,23 @@ rec {
   # ESTONIAN
 
   et_EE = et-ee;
-  et-ee = mkDict rec {
+  et-ee = mkDict (finalAttrs: {
     pname = "hunspell-dict-et-ee";
-    name = pname;
     version = "20030606";
 
     src = fetchzip {
-      url = "http://www.meso.ee/~jjpp/speller/ispell-et_${version}.tar.gz";
-      sha256 = "sha256-MVfKekzq2RKZONsz2Ey/xSRlh2bln46YO5UdGNkFdxk=";
+      url = "http://www.meso.ee/~jjpp/speller/ispell-et_${finalAttrs.version}.tar.gz";
+      hash = "sha256-MVfKekzq2RKZONsz2Ey/xSRlh2bln46YO5UdGNkFdxk=";
     };
 
     dictFileName = "et_EE";
     readmeFile = "README";
 
     preInstall = ''
-      mv latin-1/${dictFileName}.dic ./
-      mv latin-1/${dictFileName}.aff ./
+      mv latin-1/${finalAttrs.dictFileName}.dic ./
+      mv latin-1/${finalAttrs.dictFileName}.aff ./
     '';
-  };
+  });
 
   # GERMAN
 
@@ -803,13 +802,13 @@ rec {
   # UKRAINIAN
 
   uk_UA = uk-ua;
-  uk-ua = mkDict rec {
+  uk-ua = mkDict (finalAttrs: {
     pname = "hunspell-dict-uk-ua";
     version = "6.5.3";
     _version = "1727974630";
 
     src = fetchurl {
-      url = "https://extensions.libreoffice.org/assets/downloads/521/${_version}/dict-uk_UA-${version}.oxt";
+      url = "https://extensions.libreoffice.org/assets/downloads/521/${finalAttrs._version}/dict-uk_UA-${finalAttrs.version}.oxt";
       hash = "sha256-c957WHJqaf/M2QrE2H3aIDAWGoQDnDl0na7sd+kUXNI=";
     };
 
@@ -817,7 +816,7 @@ rec {
     readmeFile = "README_uk_UA.txt";
     nativeBuildInputs = [ unzip ];
     unpackCmd = ''
-      unzip $src ${dictFileName}/{${dictFileName}.dic,${dictFileName}.aff,${readmeFile}}
+      unzip $src ${finalAttrs.dictFileName}/{${finalAttrs.dictFileName}.dic,${finalAttrs.dictFileName}.aff,${finalAttrs.readmeFile}}
     '';
 
     meta = {
@@ -827,18 +826,18 @@ rec {
       maintainers = with lib.maintainers; [ dywedir ];
       platforms = lib.platforms.all;
     };
-  };
+  });
 
   # UZBEK
   uz_UZ = uz-uz;
-  uz-uz = mkDict rec {
+  uz-uz = mkDict (finalAttrs: {
     pname = "hunspell-dict-uz-uz";
     version = "0.1.0";
 
     src = fetchFromGitHub {
       owner = "uzbek-net";
       repo = "uz-hunspell";
-      tag = version;
+      tag = finalAttrs.version;
       hash = "sha256-EUYhnUWUy45AYGH+HoxaFFCBVnotsIm4GlpMBgnHxdo=";
     };
 
@@ -854,7 +853,7 @@ rec {
       ];
       teams = [ lib.teams.uzinfocom ];
     };
-  };
+  });
 
   # RUSSIAN
 
@@ -898,13 +897,13 @@ rec {
   # DANISH
 
   da_DK = da-dk;
-  da-dk = mkDict rec {
+  da-dk = mkDict (finalAttrs: {
     pname = "hunspell-dict-da-dk";
     version = "2.5.189";
 
     src = fetchurl {
-      url = "https://stavekontrolden.dk/dictionaries/da_DK/da_DK-${version}.oxt";
-      sha256 = "sha256:0i1cw0nfg24b0sg2yc3q7315ng5vc5245nvh0l1cndkn2c9z4978";
+      url = "https://stavekontrolden.dk/dictionaries/da_DK/da_DK-${finalAttrs.version}.oxt";
+      hash = "sha256-6CTyExN2NssCBXDbQkRhuzxbwjh4MC+eBouI5yzgLEQ=";
     };
 
     shortName = "da-dk";
@@ -913,7 +912,7 @@ rec {
     readmeFile = "README_da_DK.txt";
     nativeBuildInputs = [ unzip ];
     unpackCmd = ''
-      unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile} -d ${dictFileName}
+      unzip $src ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile} -d ${finalAttrs.dictFileName}
     '';
 
     meta = {
@@ -926,20 +925,20 @@ rec {
       ];
       maintainers = with lib.maintainers; [ louisdk1 ];
     };
-  };
+  });
 
   # DUTCH
 
   nl_NL = nl_nl;
-  nl_nl = mkDict rec {
+  nl_nl = mkDict (finalAttrs: {
     pname = "hunspell-dict-nl-nl";
     version = "2.20.19";
 
     src = fetchFromGitHub {
       owner = "OpenTaal";
       repo = "opentaal-hunspell";
-      rev = version;
-      sha256 = "0jma8mmrncyzd77kxliyngs4z6z4769g3nh0a7xn2pd4s5y2xdpy";
+      rev = finalAttrs.version;
+      hash = "sha256-/rYufNGkXWH7UQDa8ZI55JtP9LM+0j7Pad8zm2tFqko=";
     };
 
     preInstall = ''
@@ -959,7 +958,7 @@ rec {
       ];
       maintainers = with lib.maintainers; [ artturin ];
     };
-  };
+  });
 
   # HEBREW
 
@@ -1049,15 +1048,15 @@ rec {
 
   # TOKI PONA
 
-  tok = mkDict rec {
+  tok = mkDict (finalAttrs: {
     pname = "hunspell-dict-tok";
     version = "20220829";
     dictFileName = "tok";
     readmeFile = "README.en.adoc";
 
     src = fetchzip {
-      url = "https://github.com/somasis/hunspell-tok/releases/download/${version}/hunspell-tok-${version}.tar.gz";
-      sha256 = "sha256-RiAODKXPUeIcf8IFcU6Tacehq5S8GYuPTuxEiN2CXD0=";
+      url = "https://github.com/somasis/hunspell-tok/releases/download/${finalAttrs.version}/hunspell-tok-${finalAttrs.version}.tar.gz";
+      hash = "sha256-RiAODKXPUeIcf8IFcU6Tacehq5S8GYuPTuxEiN2CXD0=";
     };
 
     dontBuild = true;
@@ -1074,7 +1073,7 @@ rec {
       maintainers = with lib.maintainers; [ somasis ];
       platforms = lib.platforms.all;
     };
-  };
+  });
 
   # POLISH
 
@@ -1153,32 +1152,32 @@ rec {
 
   # ROMANIAN
   ro_RO = ro-ro;
-  ro-ro = mkDict rec {
+  ro-ro = mkDict (finalAttrs: {
     pname = "hunspell-dict-ro-ro";
     version = "3.3.10";
     shortName = "ro-ro";
     dictFileName = "ro_RO";
-    fileName = "${dictFileName}.${version}.zip";
+    fileName = "${finalAttrs.dictFileName}.${finalAttrs.version}.zip";
     shortDescription = "Romanian (Romania)";
     readmeFile = "README";
 
     src = fetchurl {
-      url = "mirror://sourceforge/rospell/${fileName}";
+      url = "mirror://sourceforge/rospell/${finalAttrs.fileName}";
       hash = "sha256-fxKNZOoGyeZxHDCxGMCv7vsBTY8zyS2szfRVq6LQRRk=";
     };
 
     nativeBuildInputs = [ unzip ];
     unpackCmd = ''
-      unzip $src ${dictFileName}.aff ${dictFileName}.dic ${readmeFile} -d ${dictFileName}
+      unzip $src ${finalAttrs.dictFileName}.aff ${finalAttrs.dictFileName}.dic ${finalAttrs.readmeFile} -d ${finalAttrs.dictFileName}
     '';
 
     meta = {
-      description = "Hunspell dictionary for ${shortDescription} from rospell";
+      description = "Hunspell dictionary for ${finalAttrs.shortDescription} from rospell";
       homepage = "https://sourceforge.net/projects/rospell/";
       license = with lib.licenses; [ gpl2Only ];
       maintainers = with lib.maintainers; [ Andy3153 ];
     };
-  };
+  });
 
   # Turkish
   tr_TR = tr-tr;
@@ -1222,14 +1221,14 @@ rec {
 
   # KOREAN
   ko_KR = ko-kr;
-  ko-kr = mkDict rec {
+  ko-kr = mkDict (finalAttrs: {
     pname = "hunspell-dict-ko-kr";
     version = "0.7.94";
 
     src = fetchFromGitHub {
       owner = "spellcheck-ko";
       repo = "hunspell-dict-ko";
-      rev = version;
+      rev = finalAttrs.version;
       hash = "sha256-eHuNppqB536wHXftzDghpB3cM9CNFKW1z8f0SNkEiD8=";
     };
 
@@ -1253,5 +1252,5 @@ rec {
       ];
       maintainers = with lib.maintainers; [ honnip ];
     };
-  };
+  });
 }
