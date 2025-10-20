From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] hunspellDicts: mkDictFromRla to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:54 +0000
Message-ID: <453947.patch.c7a832bb6af8@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/c7a832bb6af854a2906912e2f1ba2dd0bc5ac898
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 104 ++++++++++++----------
 1 file changed, 57 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index d9309be87562..06858494a28f 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -58,62 +58,72 @@ let
       };
   };
 
-  mkDictFromRla =
-    {
-      shortName,
-      shortDescription,
-      dictFileName,
-    }:
-    mkDict (finalAttrs: {
-      inherit dictFileName;
-      pname = "hunspell-dict-${shortName}-rla";
-      version = "2.5";
+  mkDictFromRla = lib.extendMkDerivation {
+    constructDrv = mkDict;
 
-      readmeFile = "README.txt";
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+    ];
 
-      src = fetchFromGitHub {
-        owner = "sbosio";
-        repo = "rla-es";
-        rev = "v${finalAttrs.version}";
-        hash = "sha256-oGnxOGHzDogzUMZESydIxRTbq9Dmd03flwHx16AK1yk=";
-      };
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        ...
+      }@args:
+      {
+        pname = "hunspell-dict-${shortName}-rla";
+        version = "2.5";
 
-      postPatch = ''
-        substituteInPlace ortograf/herramientas/make_dict.sh \
-           --replace /bin/bash ${bash}/bin/bash \
-           --replace /dev/stderr stderr.log
+        readmeFile = "README.txt";
 
-        substituteInPlace ortograf/herramientas/remover_comentarios.sh \
-           --replace /bin/bash ${bash}/bin/bash \
-      '';
+        src = fetchFromGitHub {
+          owner = "sbosio";
+          repo = "rla-es";
+          rev = "v${finalAttrs.version}";
+          hash = "sha256-oGnxOGHzDogzUMZESydIxRTbq9Dmd03flwHx16AK1yk=";
+        };
 
-      nativeBuildInputs = [
-        bash
-        coreutils
-        which
-        zip
-        unzip
-      ];
+        postPatch = ''
+          patchShebangs --build ortograf/herramientas
 
-      buildPhase = ''
-        cd ortograf/herramientas
-        bash -x ./make_dict.sh -l ${finalAttrs.dictFileName} -2
-        unzip ${finalAttrs.dictFileName}.zip \
-          ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
-      '';
+          substituteInPlace ortograf/herramientas/make_dict.sh \
+             --replace /dev/stderr stderr.log
+        '';
 
-      meta = {
-        description = "Hunspell dictionary for ${shortDescription} from rla";
-        homepage = "https://github.com/sbosio/rla-es";
-        license = with lib.licenses; [
-          gpl3
-          lgpl3
-          mpl11
+        depsBuildBuild = [
+          which
+          zip
+          unzip
         ];
-        maintainers = with lib.maintainers; [ renzo ];
-        platforms = lib.platforms.all;
+
+        buildPhase = ''
+          runHook preBuild
+
+          cd ortograf/herramientas
+          ./make_dict.sh -l ${finalAttrs.dictFileName} -2
+
+          unzip ${finalAttrs.dictFileName}.zip \
+            ${finalAttrs.dictFileName}.dic ${finalAttrs.dictFileName}.aff ${finalAttrs.readmeFile}
+
+          runHook postBuild
+        '';
+
+        meta = {
+          description = "Hunspell dictionary for ${shortDescription} from rla";
+          homepage = "https://github.com/sbosio/rla-es";
+          license = with lib.licenses; [
+            gpl3
+            lgpl3
+            mpl11
+          ];
+          maintainers = with lib.maintainers; [ renzo ];
+          platforms = lib.platforms.all;
+        };
       };
-    });
+  };
 
   mkDictFromDSSO =
     {
