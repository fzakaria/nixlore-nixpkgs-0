From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] hunspellDicts: mkDictFromDSSO to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:56 +0000
Message-ID: <453947.patch.e63c0c67bd7e@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/e63c0c67bd7e1ee9e3485cb055c684ee5f219a88
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 103 ++++++++++++----------
 1 file changed, 56 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index b7a0b8ff9ad5..4421b9919c8f 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -126,66 +126,75 @@ let
       };
   };
 
-  mkDictFromDSSO =
-    {
-      shortName,
-      shortDescription,
-      dictFileName,
-    }:
-    mkDict (finalAttrs: {
-      inherit dictFileName;
-      pname = "hunspell-dict-${shortName}-dsso";
-      version = "2.40";
+  mkDictFromDSSO = lib.extendMkDerivation {
+    constructDrv = mkDict;
 
-      # Should really use a string function or something
-      _version = "2-40";
-      _name = "ooo_swedish_dict_${finalAttrs._version}";
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+    ];
 
-      readmeFile = "LICENSE_en_US.txt";
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        ...
+      }@args:
+      {
+        pname = "hunspell-dict-${shortName}-dsso";
+        version = "2.40";
 
-      src = fetchurl {
-        url = "https://extensions.libreoffice.org/extensions/swedish-spelling-dictionary-den-stora-svenska-ordlistan/${finalAttrs.version}/@@download/file/${finalAttrs._name}.oxt";
-        hash = "sha256-uYKIHMdfXErxGZU1vUc17kdr3Ejt9j4/BftPcVZUp7w=";
-      };
+        # Should really use a string function or something
+        _version = "2-40";
+        _name = "ooo_swedish_dict_${finalAttrs._version}";
 
-      unpackCmd = ''
-        unzip $curSrc dictionaries/${finalAttrs.dictFileName}.dic dictionaries/${finalAttrs.dictFileName}.aff $readmeFile
-      '';
-      sourceRoot = ".";
+        readmeFile = "LICENSE_en_US.txt";
 
-      depsBuildBuild = [ unzip ];
+        src = fetchurl {
+          url = "https://extensions.libreoffice.org/extensions/swedish-spelling-dictionary-den-stora-svenska-ordlistan/${finalAttrs.version}/@@download/file/${finalAttrs._name}.oxt";
+          hash = "sha256-uYKIHMdfXErxGZU1vUc17kdr3Ejt9j4/BftPcVZUp7w=";
+        };
 
-      installPhase = ''
-        runHook preInstall
+        unpackCmd = ''
+          unzip $curSrc dictionaries/${finalAttrs.dictFileName}.dic dictionaries/${finalAttrs.dictFileName}.aff $readmeFile
+        '';
+        sourceRoot = ".";
 
-        # hunspell dicts
-        install -dm755 "$out/share/hunspell"
-        install -m644 dictionaries/${finalAttrs.dictFileName}.dic "$out/share/hunspell/"
-        install -m644 dictionaries/${finalAttrs.dictFileName}.aff "$out/share/hunspell/"
+        depsBuildBuild = [ unzip ];
 
-        # myspell dicts symlinks
-        install -dm755 "$out/share/myspell/dicts"
-        ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.dic" "$out/share/myspell/dicts/"
-        ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.aff" "$out/share/myspell/dicts/"
+        installPhase = ''
+          runHook preInstall
 
-        # docs
-        install -dm755 "$out/share/doc"
-        install -m644 ${finalAttrs.readmeFile} $out/share/doc/${finalAttrs.pname}.txt
+          # hunspell dicts
+          install -dm755 "$out/share/hunspell"
+          install -m644 dictionaries/${finalAttrs.dictFileName}.dic "$out/share/hunspell/"
+          install -m644 dictionaries/${finalAttrs.dictFileName}.aff "$out/share/hunspell/"
 
-        runHook postInstall
-      '';
+          # myspell dicts symlinks
+          install -dm755 "$out/share/myspell/dicts"
+          ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.dic" "$out/share/myspell/dicts/"
+          ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.aff" "$out/share/myspell/dicts/"
 
-      meta = {
-        longDescription = ''
-          Svensk ordlista baserad på DSSO (den stora svenska ordlistan) och Göran
-          Anderssons (goran@init.se) arbete med denna. Ordlistan hämtas från
-          LibreOffice då dsso.se inte längre verkar vara med oss.
+          # docs
+          install -dm755 "$out/share/doc"
+          install -m644 ${finalAttrs.readmeFile} $out/share/doc/${finalAttrs.pname}.txt
+
+          runHook postInstall
         '';
-        description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
-        license = lib.licenses.lgpl3;
-        platforms = lib.platforms.all;
+
+        meta = {
+          longDescription = ''
+            Svensk ordlista baserad på DSSO (den stora svenska ordlistan) och Göran
+            Anderssons (goran@init.se) arbete med denna. Ordlistan hämtas från
+            LibreOffice då dsso.se inte längre verkar vara med oss.
+          '';
+          description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
+          license = lib.licenses.lgpl3;
+          platforms = lib.platforms.all;
+        };
       };
-    });
+  };
 
   mkDictFromDicollecte =
     {
