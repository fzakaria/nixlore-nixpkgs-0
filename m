From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] hunspellDicts: mkDictFromJ3e to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:50 +0000
Message-ID: <453947.patch.835354c791bb@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/835354c791bbbb6b44f8b3d7112f6c8c18b07f1b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 101 +++++++++++++---------
 1 file changed, 61 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index b5443ff33ee7..a815681bac3d 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -293,53 +293,74 @@ let
       };
     };
 
-  mkDictFromJ3e =
-    {
-      shortName,
-      shortDescription,
-      dictFileName,
-    }:
-    stdenv.mkDerivation rec {
-      pname = "hunspell-dict-${shortName}-j3e";
-      version = "20161207";
+  mkDictFromJ3e = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
 
-      src = fetchurl {
-        url = "https://j3e.de/ispell/igerman98/dict/igerman98-${version}.tar.bz2";
-        sha256 = "1a3055hp2bc4q4nlg3gmg0147p3a1zlfnc65xiv2v9pyql1nya8p";
-      };
+    excludeDrvArgNames = [
+      "shortName"
+      "shortDescription"
+    ];
 
-      nativeBuildInputs = [
-        ispell
-        perl
-        hunspell
-      ];
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        shortDescription,
+        ...
+      }@args:
+      {
+        pname = "hunspell-dict-${shortName}-j3e";
+        version = "20161207";
 
-      dontBuild = true;
+        src = fetchurl {
+          url = "https://j3e.de/ispell/igerman98/dict/igerman98-${finalAttrs.version}.tar.bz2";
+          hash = "sha256-FylvA8X+pi127MUw6+gPatxDAnj1jUctwYQtcWEpYKg=";
+        };
 
-      installPhase = ''
-        patchShebangs bin
-        make hunspell/${dictFileName}.aff hunspell/${dictFileName}.dic
-        # hunspell dicts
-        install -dm755 "$out/share/hunspell"
-        install -m644 hunspell/${dictFileName}.dic "$out/share/hunspell/"
-        install -m644 hunspell/${dictFileName}.aff "$out/share/hunspell/"
-        # myspell dicts symlinks
-        install -dm755 "$out/share/myspell/dicts"
-        ln -sv "$out/share/hunspell/${dictFileName}.dic" "$out/share/myspell/dicts/"
-        ln -sv "$out/share/hunspell/${dictFileName}.aff" "$out/share/myspell/dicts/"
-      '';
+        postPatch = ''
+          patchShebangs --build bin
+        '';
 
-      meta = {
-        homepage = "https://www.j3e.de/ispell/igerman98/index_en.html";
-        description = shortDescription;
-        license = with lib.licenses; [
-          gpl2
-          gpl3
+        strictDeps = true;
+        nativeBuildInputs = [
+          ispell
+          perl
+          hunspell
         ];
-        maintainers = with lib.maintainers; [ timor ];
-        platforms = lib.platforms.all;
+
+        buildFlags = [
+          "hunspell/${finalAttrs.dictFileName}.aff"
+          "hunspell/${finalAttrs.dictFileName}.dic"
+        ];
+
+        installPhase = ''
+          runHook preInstall
+
+          # hunspell dicts
+          install -dm755 "$out/share/hunspell"
+          install -m644 hunspell/${finalAttrs.dictFileName}.dic "$out/share/hunspell/"
+          install -m644 hunspell/${finalAttrs.dictFileName}.aff "$out/share/hunspell/"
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
+          homepage = "https://www.j3e.de/ispell/igerman98/index_en.html";
+          description = shortDescription;
+          license = with lib.licenses; [
+            gpl2
+            gpl3
+          ];
+          maintainers = with lib.maintainers; [ timor ];
+          platforms = lib.platforms.all;
+        };
       };
-    };
+  };
 
   mkDictFromLibreOffice =
     {
