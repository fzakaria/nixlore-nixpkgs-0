From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] esdb: rename from scowl
Date: Mon, 09 Nov 2026 13:37:56 +0000
Message-ID: <585467.patch.49e315f36ae1@nixpkgs.nixlore.dev>
In-Reply-To: <585467@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467/commits/49e315f36ae186eff0c4604293af5b077cd29b72
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/wordlist.nix       |  10 +-
 pkgs/by-name/es/esdb/package.nix      | 132 ++++++++++++++++++++++++++
 pkgs/by-name/ha/halfempty/package.nix |   4 +-
 pkgs/by-name/sc/scowl/package.nix     | 130 -------------------------
 pkgs/top-level/aliases.nix            |   1 +
 5 files changed, 140 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/es/esdb/package.nix
 delete mode 100644 pkgs/by-name/sc/scowl/package.nix

diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
index 0bd1072baa22..acbdbddc2b24 100644
--- a/nixos/modules/misc/wordlist.nix
+++ b/nixos/modules/misc/wordlist.nix
@@ -20,12 +20,12 @@ in
         type = lib.types.attrsOf (lib.types.nonEmptyListOf lib.types.path);
 
         default = {
-          WORDLIST = [ "${pkgs.scowl}/share/dict/words.txt" ];
+          WORDLIST = [ "${pkgs.esdb}/share/dict/words.txt" ];
         };
 
         defaultText = lib.literalExpression ''
           {
-            WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
+            WORDLIST = [ "''${pkgs.esdb}/share/dict/words.txt" ];
           }
         '';
 
@@ -42,10 +42,10 @@ in
 
         example = lib.literalExpression ''
           {
-            WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
+            WORDLIST = [ "''${pkgs.esdb}/share/dict/words.txt" ];
             AUGMENTED_WORDLIST = [
-              "''${pkgs.scowl}/share/dict/words.txt"
-              "''${pkgs.scowl}/share/dict/words.variants.txt"
+              "''${pkgs.esdb}/share/dict/words.txt"
+              "''${pkgs.esdb}/share/dict/words.variants.txt"
               (builtins.toFile "extra-words" '''
                 desynchonization
                 oobleck''')
diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
new file mode 100644
index 000000000000..551778ac9554
--- /dev/null
+++ b/pkgs/by-name/es/esdb/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unzip,
+  zip,
+  libiconv,
+  perl,
+  aspell,
+  dos2unix,
+  singleWordlist ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "esdb";
+  version = "2026.02.25";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "en-wl";
+    repo = "wordlist";
+    rev = "rel-${finalAttrs.version}";
+    sha256 = "sha256-J61jhpnZcXMnoGlSuSCrKDZnnyp3Snjr+fUpTVKX64g=";
+  };
+
+  postPatch = ''
+    substituteInPlace scowl/src/Makefile \
+        --replace g++ c++
+  '';
+
+  nativeBuildInputs = [
+    unzip
+    zip
+    perl
+    aspell
+    dos2unix
+  ];
+  buildInputs = lib.optional (!stdenv.hostPlatform.isLinux) libiconv;
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
+
+  preConfigure = ''
+    patchShebangs .
+    export PERL5LIB="$PERL5LIB''${PERL5LIB:+:}$PWD/varcon"
+  '';
+
+  postBuild = lib.optionalString (singleWordlist == null) ''
+    (
+    cd scowl/speller
+    make aspell
+    make hunspell
+    )
+  '';
+
+  enableParallelBuilding = false;
+
+  installPhase =
+    if singleWordlist == null then
+      ''
+        eval "$preInstall"
+
+        mkdir -p "$out/share/scowl"
+        mkdir -p "$out/lib" "$out/share/hunspell" "$out/share/myspell"
+        mkdir -p "$out/share/dict"
+
+        cp -r scowl/speller/aspell "$out/lib/aspell"
+        cp scowl/speller/*.{aff,dic} "$out/share/hunspell"
+        ln -s "$out/share/hunspell" "$out/share/myspell/dicts"
+
+        cp scowl/final/* "$out/share/scowl"
+
+        (
+          cd scowl
+          for region in american british british_s british_z canadian australian; do
+            case $region in
+              american)
+                regcode=en-us;
+                ;;
+              british)
+                regcode=en-gb-ise;
+                ;;
+              british_s)
+                regcode=en-gb-ise;
+                ;;
+              british_z)
+                regcode=en-gb-ize;
+                ;;
+              canadian)
+                regcode=en-ca;
+                ;;
+              australian)
+                regcode=en-au;
+                ;;
+            esac
+            regcode_var="$regcode"
+            if test "$region" = british; then
+              regcode_var="en-gb"
+            fi
+
+            echo $region $regcode $regcode_sz
+            for s in 10 20 30 35 40 50 55 60 70 80 90 95; do
+              ./mk-list $regcode $s > "$out/share/dict/w$region.$s"
+              ./mk-list --variants=1 $regcode_var $s > "$out/share/dict/w$region.variants.$s"
+              ./mk-list --variants=2 $regcode_var $s > "$out/share/dict/w$region.acceptable.$s"
+            done
+            ./mk-list $regcode 60 > "$out/share/dict/w$region.txt"
+            ./mk-list --variants=1 $regcode_var 60 > "$out/share/dict/w$region.variants.txt"
+            ./mk-list --variants=2 $regcode_var 80 > "$out/share/dict/w$region.scrabble.txt"
+          done
+          ./mk-list --variants=1 en-gb 60 > "$out/share/dict/words.variants.txt"
+          ./mk-list --variants=1 en-gb 80 > "$out/share/dict/words.scrabble.txt"
+          ./mk-list en-gb-ise 60 > "$out/share/dict/words.txt"
+        )
+
+        eval "$postInstall"
+      ''
+    else
+      ''
+        mkdir -p "$out/share/dict"
+        cd scowl
+        ./mk-list ${singleWordlist} > "$out/share/dict/words.txt"
+      '';
+
+  meta = {
+    description = "Spell checker oriented word lists";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
+    homepage = "http://wordlist.aspell.net/";
+  };
+})
diff --git a/pkgs/by-name/ha/halfempty/package.nix b/pkgs/by-name/ha/halfempty/package.nix
index b8307f554b38..9ba707bcf3f4 100644
--- a/pkgs/by-name/ha/halfempty/package.nix
+++ b/pkgs/by-name/ha/halfempty/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   glib,
   hexdump,
-  scowl,
+  esdb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace test/Makefile \
-      --replace '/usr/share/dict/words' '${scowl}/share/dict/words.txt'
+      --replace '/usr/share/dict/words' '${esdb}/share/dict/words.txt'
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/sc/scowl/package.nix b/pkgs/by-name/sc/scowl/package.nix
deleted file mode 100644
index 6b998c40f7cc..000000000000
--- a/pkgs/by-name/sc/scowl/package.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unzip,
-  zip,
-  libiconv,
-  perl,
-  aspell,
-  dos2unix,
-  singleWordlist ? null,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "scowl";
-  version = "2020.12.07";
-
-  src = fetchFromGitHub {
-    owner = "en-wl";
-    repo = "wordlist";
-    rev = "rel-${finalAttrs.version}";
-    sha256 = "sha256-J61jhpnZcXMnoGlSuSCrKDZnnyp3Snjr+fUpTVKX64g=";
-  };
-
-  postPatch = ''
-    substituteInPlace scowl/src/Makefile \
-        --replace g++ c++
-  '';
-
-  nativeBuildInputs = [
-    unzip
-    zip
-    perl
-    aspell
-    dos2unix
-  ];
-  buildInputs = lib.optional (!stdenv.hostPlatform.isLinux) libiconv;
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
-
-  preConfigure = ''
-    patchShebangs .
-    export PERL5LIB="$PERL5LIB''${PERL5LIB:+:}$PWD/varcon"
-  '';
-
-  postBuild = lib.optionalString (singleWordlist == null) ''
-    (
-    cd scowl/speller
-    make aspell
-    make hunspell
-    )
-  '';
-
-  enableParallelBuilding = false;
-
-  installPhase =
-    if singleWordlist == null then
-      ''
-        eval "$preInstall"
-
-        mkdir -p "$out/share/scowl"
-        mkdir -p "$out/lib" "$out/share/hunspell" "$out/share/myspell"
-        mkdir -p "$out/share/dict"
-
-        cp -r scowl/speller/aspell "$out/lib/aspell"
-        cp scowl/speller/*.{aff,dic} "$out/share/hunspell"
-        ln -s "$out/share/hunspell" "$out/share/myspell/dicts"
-
-        cp scowl/final/* "$out/share/scowl"
-
-        (
-          cd scowl
-          for region in american british british_s british_z canadian australian; do
-            case $region in
-              american)
-                regcode=en-us;
-                ;;
-              british)
-                regcode=en-gb-ise;
-                ;;
-              british_s)
-                regcode=en-gb-ise;
-                ;;
-              british_z)
-                regcode=en-gb-ize;
-                ;;
-              canadian)
-                regcode=en-ca;
-                ;;
-              australian)
-                regcode=en-au;
-                ;;
-            esac
-            regcode_var="$regcode"
-            if test "$region" = british; then
-              regcode_var="en-gb"
-            fi
-
-            echo $region $regcode $regcode_sz
-            for s in 10 20 30 35 40 50 55 60 70 80 90 95; do
-              ./mk-list $regcode $s > "$out/share/dict/w$region.$s"
-              ./mk-list --variants=1 $regcode_var $s > "$out/share/dict/w$region.variants.$s"
-              ./mk-list --variants=2 $regcode_var $s > "$out/share/dict/w$region.acceptable.$s"
-            done
-            ./mk-list $regcode 60 > "$out/share/dict/w$region.txt"
-            ./mk-list --variants=1 $regcode_var 60 > "$out/share/dict/w$region.variants.txt"
-            ./mk-list --variants=2 $regcode_var 80 > "$out/share/dict/w$region.scrabble.txt"
-          done
-          ./mk-list --variants=1 en-gb 60 > "$out/share/dict/words.variants.txt"
-          ./mk-list --variants=1 en-gb 80 > "$out/share/dict/words.scrabble.txt"
-          ./mk-list en-gb-ise 60 > "$out/share/dict/words.txt"
-        )
-
-        eval "$postInstall"
-      ''
-    else
-      ''
-        mkdir -p "$out/share/dict"
-        cd scowl
-        ./mk-list ${singleWordlist} > "$out/share/dict/words.txt"
-      '';
-
-  meta = {
-    description = "Spell checker oriented word lists";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.unix;
-    homepage = "http://wordlist.aspell.net/";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7020674e8b44..4968379f5afd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2452,6 +2452,7 @@ mapAliases {
   scenefx_0_4 = throw "'scenefx_0_4' has been removed in favor of newer versions."; # Added 2026-08-14
   scenefx_0_5 = scenefx; # Added 2026-08-14
   scitoken-cpp = throw "'scitoken-cpp' has been renamed to/replaced by 'scitokens-cpp'"; # Converted to throw 2025-10-27
+  scowl = esdb; # Added 2026-11-09
   scudcloud = throw "'scudcloud' has been removed as it was archived by upstream"; # Added 2025-07-24
   SDL2_classic = throw "'SDL2_classic' has been removed. Consider upgrading to 'sdl2-compat', also available as 'SDL2'."; # Added 2025-05-20
   SDL2_classic_image = throw "'SDL2_classic_image' has been removed as part of the deprecation of 'SDL2_classic'. Consider upgrading to 'SDL2_image' built with 'sdl2-compat'."; # Added 2025-05-20
