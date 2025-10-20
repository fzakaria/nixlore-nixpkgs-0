From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] hunspellDicts: mkDict to fixed-point helper
Date: Mon, 20 Oct 2025 18:38:48 +0000
Message-ID: <453947.patch.0169ef2c997a@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/0169ef2c997aa3c84ee1af3f2864c9bada707652
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 60 +++++++++++++----------
 1 file changed, 34 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 9189f8a3619c..af42d645eb4f 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -3,6 +3,7 @@
 {
   lib,
   stdenv,
+  stdenvNoCC,
   fetchurl,
   fetchzip,
   fetchFromGitHub,
@@ -18,34 +19,41 @@
 }:
 
 let
-  mkDict =
-    {
-      pname,
-      readmeFile,
-      dictFileName,
-      ...
-    }@args:
-    stdenv.mkDerivation (
+  mkDict = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pname,
+        readmeFile,
+        dictFileName,
+        ...
+      }@args:
       {
         inherit pname;
-        installPhase = ''
-          runHook preInstall
-          # hunspell dicts
-          install -dm755 "$out/share/hunspell"
-          install -m644 ${dictFileName}.dic "$out/share/hunspell/"
-          install -m644 ${dictFileName}.aff "$out/share/hunspell/"
-          # myspell dicts symlinks
-          install -dm755 "$out/share/myspell/dicts"
-          ln -sv "$out/share/hunspell/${dictFileName}.dic" "$out/share/myspell/dicts/"
-          ln -sv "$out/share/hunspell/${dictFileName}.aff" "$out/share/myspell/dicts/"
-          # docs
-          install -dm755 "$out/share/doc"
-          install -m644 ${readmeFile} $out/share/doc/${pname}.txt
-          runHook postInstall
-        '';
-      }
-      // args
-    );
+
+        strictDeps = true;
+        enableParallelBuilding = args.enableParallelBuilding or true;
+
+        installPhase =
+          args.installPhase or ''
+            runHook preInstall
+            # hunspell dicts
+            install -dm755 "$out/share/hunspell"
+            install -m644 ${dictFileName}.dic "$out/share/hunspell/"
+            install -m644 ${dictFileName}.aff "$out/share/hunspell/"
+            # myspell dicts symlinks
+            install -dm755 "$out/share/myspell/dicts"
+            ln -sv "$out/share/hunspell/${dictFileName}.dic" "$out/share/myspell/dicts/"
+            ln -sv "$out/share/hunspell/${dictFileName}.aff" "$out/share/myspell/dicts/"
+            # docs
+            install -dm755 "$out/share/doc"
+            install -m644 ${readmeFile} $out/share/doc/${finalAttrs.pname}.txt
+            runHook postInstall
+          '';
+      };
+  };
 
   mkDictFromRla =
     {
