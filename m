From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] hunspellDicts: Clean-up auxilliary helpers
Date: Mon, 20 Oct 2025 18:38:53 +0000
Message-ID: <453947.patch.44f02dfe43b5@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/44f02dfe43b50e71eda5821e68c658b3ac931e36
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 170 ++++++++++++++--------
 1 file changed, 106 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 358b1b336b64..d9309be87562 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -38,17 +38,21 @@ let
         installPhase =
           args.installPhase or ''
             runHook preInstall
+
             # hunspell dicts
             install -dm755 "$out/share/hunspell"
             install -m644 ${dictFileName}.dic "$out/share/hunspell/"
             install -m644 ${dictFileName}.aff "$out/share/hunspell/"
+
             # myspell dicts symlinks
             install -dm755 "$out/share/myspell/dicts"
             ln -sv "$out/share/hunspell/${dictFileName}.dic" "$out/share/myspell/dicts/"
             ln -sv "$out/share/hunspell/${dictFileName}.aff" "$out/share/myspell/dicts/"
+
             # docs
             install -dm755 "$out/share/doc"
             install -m644 ${readmeFile} $out/share/doc/${finalAttrs.pname}.txt
+
             runHook postInstall
           '';
       };
@@ -62,33 +66,18 @@ let
     }:
     mkDict (finalAttrs: {
       inherit dictFileName;
-      version = "2.5";
       pname = "hunspell-dict-${shortName}-rla";
+      version = "2.5";
+
       readmeFile = "README.txt";
+
       src = fetchFromGitHub {
         owner = "sbosio";
         repo = "rla-es";
         rev = "v${finalAttrs.version}";
         hash = "sha256-oGnxOGHzDogzUMZESydIxRTbq9Dmd03flwHx16AK1yk=";
       };
-      meta = {
-        description = "Hunspell dictionary for ${shortDescription} from rla";
-        homepage = "https://github.com/sbosio/rla-es";
-        license = with lib.licenses; [
-          gpl3
-          lgpl3
-          mpl11
-        ];
-        maintainers = with lib.maintainers; [ renzo ];
-        platforms = lib.platforms.all;
-      };
-      nativeBuildInputs = [
-        bash
-        coreutils
-        which
-        zip
-        unzip
-      ];
+
       postPatch = ''
         substituteInPlace ortograf/herramientas/make_dict.sh \
            --replace /bin/bash ${bash}/bin/bash \
@@ -97,12 +86,33 @@ let
         substituteInPlace ortograf/herramientas/remover_comentarios.sh \
            --replace /bin/bash ${bash}/bin/bash \
       '';
+
+      nativeBuildInputs = [
+        bash
+        coreutils
+        which
+        zip
+        unzip
+      ];
+
       buildPhase = ''
         cd ortograf/herramientas
         bash -x ./make_dict.sh -l ${finalAttrs.dictFileName} -2
         unzip ${finalAttrs.dictFileName}.zip \
           ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
       '';
+
+      meta = {
+        description = "Hunspell dictionary for ${shortDescription} from rla";
+        homepage = "https://github.com/sbosio/rla-es";
+        license = with lib.licenses; [
+          gpl3
+          lgpl3
+          mpl11
+        ];
+        maintainers = with lib.maintainers; [ renzo ];
+        platforms = lib.platforms.all;
+      };
     });
 
   mkDictFromDSSO =
@@ -113,44 +123,57 @@ let
     }:
     mkDict (finalAttrs: {
       inherit dictFileName;
+      pname = "hunspell-dict-${shortName}-dsso";
       version = "2.40";
+
       # Should really use a string function or something
       _version = "2-40";
-      pname = "hunspell-dict-${shortName}-dsso";
       _name = "ooo_swedish_dict_${finalAttrs._version}";
+
       readmeFile = "LICENSE_en_US.txt";
+
       src = fetchurl {
         url = "https://extensions.libreoffice.org/extensions/swedish-spelling-dictionary-den-stora-svenska-ordlistan/${finalAttrs.version}/@@download/file/${finalAttrs._name}.oxt";
         hash = "sha256-uYKIHMdfXErxGZU1vUc17kdr3Ejt9j4/BftPcVZUp7w=";
       };
-      meta = {
-        longDescription = ''
-          Svensk ordlista baserad på DSSO (den stora svenska ordlistan) och Göran
-          Anderssons (goran@init.se) arbete med denna. Ordlistan hämtas från
-          LibreOffice då dsso.se inte längre verkar vara med oss.
-        '';
-        description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
-        license = lib.licenses.lgpl3;
-        platforms = lib.platforms.all;
-      };
-      nativeBuildInputs = [ unzip ];
-      sourceRoot = ".";
+
       unpackCmd = ''
         unzip $curSrc dictionaries/${finalAttrs.dictFileName}.dic dictionaries/${finalAttrs.dictFileName}.aff $readmeFile
       '';
+      sourceRoot = ".";
+
+      depsBuildBuild = [ unzip ];
+
       installPhase = ''
+        runHook preInstall
+
         # hunspell dicts
         install -dm755 "$out/share/hunspell"
         install -m644 dictionaries/${finalAttrs.dictFileName}.dic "$out/share/hunspell/"
         install -m644 dictionaries/${finalAttrs.dictFileName}.aff "$out/share/hunspell/"
+
         # myspell dicts symlinks
         install -dm755 "$out/share/myspell/dicts"
         ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.dic" "$out/share/myspell/dicts/"
         ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.aff" "$out/share/myspell/dicts/"
+
         # docs
         install -dm755 "$out/share/doc"
         install -m644 ${finalAttrs.readmeFile} $out/share/doc/${finalAttrs.pname}.txt
+
+        runHook postInstall
       '';
+
+      meta = {
+        longDescription = ''
+          Svensk ordlista baserad på DSSO (den stora svenska ordlistan) och Göran
+          Anderssons (goran@init.se) arbete med denna. Ordlistan hämtas från
+          LibreOffice då dsso.se inte längre verkar vara med oss.
+        '';
+        description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
+        license = lib.licenses.lgpl3;
+        platforms = lib.platforms.all;
+      };
     });
 
   mkDictFromDicollecte =
@@ -163,32 +186,38 @@ let
     }:
     mkDict (finalAttrs: {
       inherit dictFileName;
-      version = "5.3";
       pname = "hunspell-dict-${shortName}-dicollecte";
+      version = "5.3";
+
       readmeFile = "README_dict_fr.txt";
+
       src = fetchurl {
         url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${finalAttrs.version}.zip";
         hash = "sha256-YEZkwHUUC4iQQKQVdeIRVp607s4uwM9nDOufKgkCRzE=";
       };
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
+
       unpackCmd = ''
         unzip $curSrc ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
       '';
+      sourceRoot = ".";
+
+      depsBuildBuild = [ unzip ];
+
       postInstall = lib.optionalString isDefault ''
         for ext in aff dic; do
           ln -sv $out/share/hunspell/${finalAttrs.dictFileName}.$ext $out/share/hunspell/fr_FR.$ext
           ln -sv $out/share/myspell/dicts/${finalAttrs.dictFileName}.$ext $out/share/myspell/dicts/fr_FR.$ext
         done
       '';
+
+      meta = {
+        inherit longDescription;
+        description = "Hunspell dictionary for ${shortDescription} from Dicollecte";
+        homepage = "https://www.dicollecte.org/home.php?prj=fr";
+        license = lib.licenses.mpl20;
+        maintainers = with lib.maintainers; [ renzo ];
+        platforms = lib.platforms.all;
+      };
     });
 
   mkDictFromWordlist =
@@ -201,27 +230,32 @@ let
     }:
     mkDict (finalAttrs: {
       inherit src srcFileName dictFileName;
-      version = "2018.04.16";
       pname = "hunspell-dict-${shortName}-wordlist";
+      version = "2018.04.16";
+
       srcReadmeFile = "README_" + finalAttrs.srcFileName + ".txt";
       readmeFile = "README_" + finalAttrs.dictFileName + ".txt";
-      meta = {
-        description = "Hunspell dictionary for ${shortDescription} from Wordlist";
-        homepage = "http://wordlist.aspell.net/";
-        license = lib.licenses.bsd3;
-        maintainers = with lib.maintainers; [ renzo ];
-        platforms = lib.platforms.all;
-      };
-      nativeBuildInputs = [ unzip ];
-      sourceRoot = ".";
+
       unpackCmd = ''
         unzip $curSrc ${finalAttrs.srcFileName}.dic ${finalAttrs.srcFileName}.aff ${finalAttrs.srcReadmeFile}
       '';
+      sourceRoot = ".";
+
       postUnpack = ''
         mv ${finalAttrs.srcFileName}.dic ${finalAttrs.dictFileName}.dic || true
         mv ${finalAttrs.srcFileName}.aff ${finalAttrs.dictFileName}.aff || true
         mv ${finalAttrs.srcReadmeFile} ${finalAttrs.readmeFile}         || true
       '';
+
+      depsBuildBuild = [ unzip ];
+
+      meta = {
+        description = "Hunspell dictionary for ${shortDescription} from Wordlist";
+        homepage = "http://wordlist.aspell.net/";
+        license = lib.licenses.bsd3;
+        maintainers = with lib.maintainers; [ renzo ];
+        platforms = lib.platforms.all;
+      };
     });
 
   mkDictFromLinguistico =
@@ -233,9 +267,23 @@ let
     }:
     mkDict (finalAttrs: {
       inherit src dictFileName;
-      version = "2.4";
       pname = "hunspell-dict-${shortName}-linguistico";
+      version = "2.4";
+
       readmeFile = finalAttrs.dictFileName + "_README.txt";
+
+      unpackCmd = ''
+        unzip $curSrc ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
+      '';
+      sourceRoot = ".";
+
+      prePatch = ''
+        # Fix dic file empty lines (FS#22275)
+        sed '/^\/$/d' -i ${finalAttrs.dictFileName}.dic
+      '';
+
+      depsBuildBuild = [ unzip ];
+
       meta = {
         description = "Hunspell dictionary for ${shortDescription}";
         homepage = "https://sourceforge.net/projects/linguistico/";
@@ -243,15 +291,6 @@ let
         maintainers = with lib.maintainers; [ renzo ];
         platforms = lib.platforms.all;
       };
-      nativeBuildInputs = [ unzip ];
-      sourceRoot = ".";
-      prePatch = ''
-        # Fix dic file empty lines (FS#22275)
-        sed '/^\/$/d' -i ${finalAttrs.dictFileName}.dic
-      '';
-      unpackCmd = ''
-        unzip $curSrc ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
-      '';
     });
 
   mkDictFromXuxen = lib.extendMkDerivation {
@@ -387,18 +426,21 @@ let
       sourceRoot ? dictFileName,
     }:
     mkDict (finalAttrs: {
+      inherit dictFileName readmeFile;
       pname = "hunspell-dict-${shortName}-libreoffice";
       version = "6.3.0.4";
-      inherit dictFileName readmeFile;
+
       src = fetchFromGitHub {
         owner = "LibreOffice";
         repo = "dictionaries";
         rev = "libreoffice-${finalAttrs.version}";
         hash = "sha256-w/iD26CfTLCMnYPxN1awkN911WOG6qMTRZwdmx9Y5JM=";
       };
+
       buildPhase = ''
         cp -a ${sourceRoot}/* .
       '';
+
       meta = {
         homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
         description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
