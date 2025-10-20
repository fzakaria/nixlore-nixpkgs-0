From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] hunspellDicts: mkDictFromLinguistico to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:59 +0000
Message-ID: <453947.patch.cf3b4ee67039@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/cf3b4ee67039c6950bd61f4324064c2e65c51e91
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 64 +++++++++++++----------
 1 file changed, 36 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index df4e732a6d54..0c6f70a5e924 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -299,40 +299,48 @@ let
       };
   };
 
-  mkDictFromLinguistico =
-    {
-      shortName,
-      shortDescription,
-      dictFileName,
-      src,
-    }:
-    mkDict (finalAttrs: {
-      inherit src dictFileName;
-      pname = "hunspell-dict-${shortName}-linguistico";
-      version = "2.4";
+  mkDictFromLinguistico = lib.extendMkDerivation {
+    constructDrv = mkDict;
 
-      readmeFile = finalAttrs.dictFileName + "_README.txt";
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+    ];
 
-      unpackCmd = ''
-        unzip $curSrc ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
-      '';
-      sourceRoot = ".";
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        ...
+      }@args:
+      {
+        pname = "hunspell-dict-${shortName}-linguistico";
+        version = "2.4";
 
-      prePatch = ''
-        # Fix dic file empty lines (FS#22275)
-        sed '/^\/$/d' -i ${finalAttrs.dictFileName}.dic
-      '';
+        readmeFile = finalAttrs.dictFileName + "_README.txt";
 
-      depsBuildBuild = [ unzip ];
+        unpackCmd = ''
+          unzip $curSrc ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
+        '';
+        sourceRoot = ".";
 
-      meta = {
-        description = "Hunspell dictionary for ${shortDescription}";
-        homepage = "https://sourceforge.net/projects/linguistico/";
-        license = lib.licenses.gpl3;
-        maintainers = with lib.maintainers; [ renzo ];
-        platforms = lib.platforms.all;
+        prePatch = ''
+          # Fix dic file empty lines (FS#22275)
+          sed '/^\/$/d' -i ${finalAttrs.dictFileName}.dic
+        '';
+
+        depsBuildBuild = [ unzip ];
+
+        meta = {
+          description = "Hunspell dictionary for ${shortDescription}";
+          homepage = "https://sourceforge.net/projects/linguistico/";
+          license = lib.licenses.gpl3;
+          maintainers = with lib.maintainers; [ renzo ];
+          platforms = lib.platforms.all;
+        };
       };
-    });
+  };
 
   mkDictFromXuxen = lib.extendMkDerivation {
     constructDrv = stdenvNoCC.mkDerivation;
