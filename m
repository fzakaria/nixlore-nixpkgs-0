From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] hunspellDictsChromium: mkDictFromChromium to fixed-point helper
Date: Mon, 20 Oct 2025 18:39:03 +0000
Message-ID: <453947.patch.81a08aedccb4@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/81a08aedccb491057d09ec41aa28363c78c6530f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hu/hunspell/dictionaries-chromium.nix     | 111 ++++++++++--------
 1 file changed, 60 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index 40458378adf3..d00e681f7092 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -1,64 +1,73 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchgit,
 }:
 
 let
-  mkDictFromChromium =
-    {
-      shortName,
-      dictFileName,
-      shortDescription,
-    }:
-    stdenv.mkDerivation {
-      pname = "hunspell-dict-${shortName}-chromium";
-      version = "115.0.5790.170";
-
-      src = fetchgit {
-        url = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries";
-        rev = "41cdffd71c9948f63c7ad36e1fb0ff519aa7a37e";
-        hash = "sha256-67mvpJRFFa9eMfyqFMURlbxOaTJBICnk+gl0b0mEHl8=";
-      };
-
-      dontBuild = true;
-
-      installPhase = ''
-        cp ${dictFileName} $out
-      '';
-
-      passthru = {
-        # As chromium needs the exact filename in ~/.config/chromium/Dictionaries,
-        # this value needs to be known to tools using the package if they want to
-        # link the file correctly.
-        inherit dictFileName;
-
-        updateScript = ./update-chromium-dictionaries.py;
-      };
-
-      meta = {
-        homepage = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries/";
-        description = "Chromium compatible hunspell dictionary for ${shortDescription}";
-        longDescription = ''
-          Humspell directories in Chromium's custom bdic format
-
-          See https://www.chromium.org/developers/how-tos/editing-the-spell-checking-dictionaries/
+  mkDictFromChromium = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+
+    excludeDrvArgNames = [
+      "shortName"
+      "dictFileName"
+      "shortDescription"
+    ];
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        shortName,
+        dictFileName,
+        shortDescription,
+        ...
+      }@args:
+      {
+        pname = "hunspell-dict-${shortName}-chromium";
+        version = "115.0.5790.170";
+
+        src = fetchgit {
+          url = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries";
+          rev = "41cdffd71c9948f63c7ad36e1fb0ff519aa7a37e";
+          hash = "sha256-67mvpJRFFa9eMfyqFMURlbxOaTJBICnk+gl0b0mEHl8=";
+        };
+
+        dontBuild = true;
+
+        installPhase = ''
+          cp ${dictFileName} $out
         '';
-        license = with lib.licenses; [
-          gpl2
-          lgpl21
-          mpl11
-          lgpl3
-        ];
-        maintainers = with lib.maintainers; [ networkexception ];
-        platforms = lib.platforms.all;
+
+        passthru = {
+          # As chromium needs the exact filename in ~/.config/chromium/Dictionaries,
+          # this value needs to be known to tools using the package if they want to
+          # link the file correctly.
+          inherit dictFileName;
+
+          updateScript = ./update-chromium-dictionaries.py;
+        };
+
+        meta = {
+          homepage = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries/";
+          description = "Chromium compatible hunspell dictionary for ${shortDescription}";
+          longDescription = ''
+            Hunspell directories in Chromium's custom bdic format
+
+            See https://www.chromium.org/developers/how-tos/editing-the-spell-checking-dictionaries/
+          '';
+          license = with lib.licenses; [
+            gpl2
+            lgpl21
+            mpl11
+            lgpl3
+          ];
+          maintainers = with lib.maintainers; [ networkexception ];
+          platforms = lib.platforms.all;
+        };
       };
-    };
+  };
 in
 rec {
-
-  inherit mkDictFromChromium;
-
   # ENGLISH
 
   en_US = en-us;
