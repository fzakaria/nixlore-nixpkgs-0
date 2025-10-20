From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] hunspellDicts: mkDictFromDicollecte to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:57 +0000
Message-ID: <453947.patch.b9fd6058b12c@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/b9fd6058b12c4efd85b99d9117afb26b16a9758d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 83 +++++++++++++----------
 1 file changed, 47 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 4421b9919c8f..c07828f7576a 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -196,49 +196,60 @@ let
       };
   };
 
-  mkDictFromDicollecte =
-    {
-      shortName,
-      shortDescription,
-      longDescription,
-      dictFileName,
-      isDefault ? false,
-    }:
-    mkDict (finalAttrs: {
-      inherit dictFileName;
-      pname = "hunspell-dict-${shortName}-dicollecte";
-      version = "5.3";
+  mkDictFromDicollecte = lib.extendMkDerivation {
+    constructDrv = mkDict;
 
-      readmeFile = "README_dict_fr.txt";
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+      "longDescription"
+      "isDefault"
+    ];
 
-      src = fetchurl {
-        url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${finalAttrs.version}.zip";
-        hash = "sha256-YEZkwHUUC4iQQKQVdeIRVp607s4uwM9nDOufKgkCRzE=";
-      };
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        longDescription,
+        isDefault ? false,
+        ...
+      }@args:
+      {
+        pname = "hunspell-dict-${shortName}-dicollecte";
+        version = "5.3";
 
-      unpackCmd = ''
-        unzip $curSrc ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
-      '';
-      sourceRoot = ".";
+        readmeFile = "README_dict_fr.txt";
 
-      depsBuildBuild = [ unzip ];
+        src = fetchurl {
+          url = "http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v${finalAttrs.version}.zip";
+          hash = "sha256-YEZkwHUUC4iQQKQVdeIRVp607s4uwM9nDOufKgkCRzE=";
+        };
 
-      postInstall = lib.optionalString isDefault ''
-        for ext in aff dic; do
-          ln -sv $out/share/hunspell/${finalAttrs.dictFileName}.$ext $out/share/hunspell/fr_FR.$ext
-          ln -sv $out/share/myspell/dicts/${finalAttrs.dictFileName}.$ext $out/share/myspell/dicts/fr_FR.$ext
-        done
-      '';
+        unpackCmd = ''
+          unzip $curSrc ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff "$readmeFile"
+        '';
+        sourceRoot = ".";
 
-      meta = {
-        inherit longDescription;
-        description = "Hunspell dictionary for ${shortDescription} from Dicollecte";
-        homepage = "https://www.dicollecte.org/home.php?prj=fr";
-        license = lib.licenses.mpl20;
-        maintainers = with lib.maintainers; [ renzo ];
-        platforms = lib.platforms.all;
+        depsBuildBuild = [ unzip ];
+
+        postInstall = lib.optionalString isDefault ''
+          for ext in aff dic; do
+            ln -sv $out/share/hunspell/${finalAttrs.dictFileName}.$ext $out/share/hunspell/fr_FR.$ext
+            ln -sv $out/share/myspell/dicts/${finalAttrs.dictFileName}.$ext $out/share/myspell/dicts/fr_FR.$ext
+          done
+        '';
+
+        meta = {
+          inherit longDescription;
+          description = "Hunspell dictionary for ${shortDescription} from Dicollecte";
+          homepage = "https://www.dicollecte.org/home.php?prj=fr";
+          license = lib.licenses.mpl20;
+          maintainers = with lib.maintainers; [ renzo ];
+          platforms = lib.platforms.all;
+        };
       };
-    });
+  };
 
   mkDictFromWordlist =
     {
