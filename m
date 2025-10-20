From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] hunspellDicts: mkDictFromWorldlist to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:58 +0000
Message-ID: <453947.patch.836218b11cb0@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/836218b11cb0b608ea3120a16ba5358bbff25246
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 72 +++++++++++++----------
 1 file changed, 41 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index c07828f7576a..df4e732a6d54 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -251,43 +251,53 @@ let
       };
   };
 
-  mkDictFromWordlist =
-    {
-      shortName,
-      shortDescription,
-      srcFileName,
-      dictFileName,
-      src,
-    }:
-    mkDict (finalAttrs: {
-      inherit src srcFileName dictFileName;
-      pname = "hunspell-dict-${shortName}-wordlist";
-      version = "2018.04.16";
+  mkDictFromWordlist = lib.extendMkDerivation {
+    constructDrv = mkDict;
 
-      srcReadmeFile = "README_" + finalAttrs.srcFileName + ".txt";
-      readmeFile = "README_" + finalAttrs.dictFileName + ".txt";
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+      "srcFileName"
+    ];
 
-      unpackCmd = ''
-        unzip $curSrc ${finalAttrs.srcFileName}.dic ${finalAttrs.srcFileName}.aff ${finalAttrs.srcReadmeFile}
-      '';
-      sourceRoot = ".";
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        srcFileName,
+        ...
+      }@args:
+      {
+        inherit srcFileName;
+        pname = "hunspell-dict-${shortName}-wordlist";
+        version = "2018.04.16";
 
-      postUnpack = ''
-        mv ${finalAttrs.srcFileName}.dic ${finalAttrs.dictFileName}.dic || true
-        mv ${finalAttrs.srcFileName}.aff ${finalAttrs.dictFileName}.aff || true
-        mv ${finalAttrs.srcReadmeFile} ${finalAttrs.readmeFile}         || true
-      '';
+        srcReadmeFile = "README_" + srcFileName + ".txt";
+        readmeFile = "README_" + finalAttrs.dictFileName + ".txt";
 
-      depsBuildBuild = [ unzip ];
+        unpackCmd = ''
+          unzip $curSrc ${srcFileName}.dic ${srcFileName}.aff "$srcReadmeFile"
+        '';
+        sourceRoot = ".";
 
-      meta = {
-        description = "Hunspell dictionary for ${shortDescription} from Wordlist";
-        homepage = "http://wordlist.aspell.net/";
-        license = lib.licenses.bsd3;
-        maintainers = with lib.maintainers; [ renzo ];
-        platforms = lib.platforms.all;
+        postUnpack = ''
+          mv ${srcFileName}.dic ${finalAttrs.dictFileName}.dic || true
+          mv ${srcFileName}.aff ${finalAttrs.dictFileName}.aff || true
+          mv "$srcReadmeFile" "${finalAttrs.readmeFile}" || true
+        '';
+
+        depsBuildBuild = [ unzip ];
+
+        meta = {
+          description = "Hunspell dictionary for ${shortDescription} from Wordlist";
+          homepage = "http://wordlist.aspell.net/";
+          license = lib.licenses.bsd3;
+          maintainers = with lib.maintainers; [ renzo ];
+          platforms = lib.platforms.all;
+        };
       };
-    });
+  };
 
   mkDictFromLinguistico =
     {
