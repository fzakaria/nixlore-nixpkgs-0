From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] hunspellDicts: mkDictFromXuxen to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:51 +0000
Message-ID: <453947.patch.cc0434340346@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/cc0434340346b0b6c6ee86a74ca0c44a4ee0365d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 83 +++++++++++++----------
 1 file changed, 49 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index a815681bac3d..0077860448e9 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -2,7 +2,6 @@
 
 {
   lib,
-  stdenv,
   stdenvNoCC,
   fetchurl,
   fetchzip,
@@ -255,43 +254,59 @@ let
       '';
     });
 
-  mkDictFromXuxen =
-    {
-      shortName,
-      srcs,
-      shortDescription,
-      longDescription,
-      dictFileName,
-    }:
-    stdenv.mkDerivation {
-      pname = "hunspell-dict-${shortName}-xuxen";
-      version = "5-2015.11.10";
+  mkDictFromXuxen = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
 
-      inherit srcs;
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+      "longDescription"
+    ];
 
-      sourceRoot = ".";
-      # Copy files stripping until first dash (path and hash)
-      unpackCmd = "cp $curSrc \${curSrc##*-}";
-      installPhase = ''
-        # hunspell dicts
-        install -dm755 "$out/share/hunspell"
-        install -m644 ${dictFileName}.dic "$out/share/hunspell/"
-        install -m644 ${dictFileName}.aff "$out/share/hunspell/"
-        # myspell dicts symlinks
-        install -dm755 "$out/share/myspell/dicts"
-        ln -sv "$out/share/hunspell/${dictFileName}.dic" "$out/share/myspell/dicts/"
-        ln -sv "$out/share/hunspell/${dictFileName}.aff" "$out/share/myspell/dicts/"
-      '';
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        longDescription,
+        ...
+      }@args:
+      {
+        pname = "hunspell-dict-${shortName}-xuxen";
+        version = "5-2015.11.10";
 
-      meta = {
-        homepage = "https://xuxen.eus/";
-        description = shortDescription;
-        longDescription = longDescription;
-        license = lib.licenses.gpl2;
-        maintainers = with lib.maintainers; [ zalakain ];
-        platforms = lib.platforms.all;
+        strictDeps = true;
+        sourceRoot = ".";
+
+        # Copy files stripping until first dash (path and hash)
+        unpackCmd = "cp $curSrc \${curSrc##*-}";
+
+        installPhase = ''
+          runHook preInstall
+
+          # hunspell dicts
+          install -dm755 "$out/share/hunspell"
+          install -m644 ${finalAttrs.dictFileName}.dic "$out/share/hunspell/"
+          install -m644 ${finalAttrs.dictFileName}.aff "$out/share/hunspell/"
+
+          # myspell dicts symlinks
+          install -dm755 "$out/share/myspell/dicts"
+          ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.dic" "$out/share/myspell/dicts/"
+          ln -sv "$out/share/hunspell/${finalAttrs.dictFileName}.aff" "$out/share/myspell/dicts/"
+
+          runHook postInstall
+        '';
+
+        meta = {
+          homepage = "https://xuxen.eus/";
+          description = shortDescription;
+          longDescription = longDescription;
+          license = lib.licenses.gpl2;
+          maintainers = with lib.maintainers; [ zalakain ];
+          platforms = lib.platforms.all;
+        };
       };
-    };
+  };
 
   mkDictFromJ3e = lib.extendMkDerivation {
     constructDrv = stdenvNoCC.mkDerivation;
