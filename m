From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] espeak: Fix mbrola-voices path and add tests
Date: Mon, 13 Jul 2026 14:13:20 +0000
Message-ID: <541467.patch.97bd8a97f9dc@nixpkgs.nixlore.dev>
In-Reply-To: <541467@nixpkgs.nixlore.dev>
References: <541467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541467/commits/97bd8a97f9dcc5f229402e7c37db22eb3d709b54
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eSpeak check 3 places
 - $data_dir/mbrola/<voice>
 - $data_dir/mbrola/<voice>/<voice>
 - $data_dir/mbrola/voices/<voice>

However MBROLA placed its voices in
$data_dir/mbrola/voices/<voice>/<voice>

Added tests for all eSpeak and MBROLA voices
---
 pkgs/by-name/es/espeak-ng/mbrola.patch    | 13 +++-
 pkgs/by-name/es/espeak-ng/package.nix     | 82 ++++++++++++++++++++++-
 pkgs/by-name/mb/mbrola-voices/package.nix | 49 +++++++-------
 pkgs/by-name/mb/mbrola/package.nix        |  7 +-
 4 files changed, 121 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/es/espeak-ng/mbrola.patch b/pkgs/by-name/es/espeak-ng/mbrola.patch
index ae3637e4868b..a4b3365be654 100644
--- a/pkgs/by-name/es/espeak-ng/mbrola.patch
+++ b/pkgs/by-name/es/espeak-ng/mbrola.patch
@@ -12,15 +12,24 @@ index e3e4b702..de06dd21 100644
  		/* if execution reaches this point then the exec() failed */
  		snprintf(mbr_errorbuf, sizeof(mbr_errorbuf),
 diff --git a/src/libespeak-ng/synth_mbrola.c b/src/libespeak-ng/synth_mbrola.c
-index 5f9b0458..26a05635 100644
+index 5f9b0458..f051e7b7 100644
 --- a/src/libespeak-ng/synth_mbrola.c
 +++ b/src/libespeak-ng/synth_mbrola.c
+@@ -80,7 +80,7 @@ espeak_ng_STATUS LoadMbrolaTable(const char *mbrola_voice, const char *phtrans,
+ 	int ix;
+ 	int *pw;
+ 	FILE *f_in;
+-	char path[sizeof(path_home)+15];
++	char path[4096];
+ 
+ 	mbrola_name[0] = 0;
+ 	mbrola_delay = 0;
 @@ -95,7 +95,7 @@ espeak_ng_STATUS LoadMbrolaTable(const char *mbrola_voice, const char *phtrans,
  	if (!load_MBR())
  		return ENS_MBROLA_NOT_FOUND;
  
 -	sprintf(path, "%s/mbrola/%s", path_home, mbrola_voice);
-+	sprintf(path, "%s/@mbrola@/%s", path_home, mbrola_voice);
++	sprintf(path, "@mbrola@/share/mbrola/%s/%s", mbrola_voice, mbrola_voice);
  #if PLATFORM_POSIX
  	// if not found, then also look in
  	//   $data_dir/mbrola/xx, $data_dir/mbrola/xx/xx, $data_dir/mbrola/voices/xx
diff --git a/pkgs/by-name/es/espeak-ng/package.nix b/pkgs/by-name/es/espeak-ng/package.nix
index 2dcc47110610..9bbc214cc9fb 100644
--- a/pkgs/by-name/es/espeak-ng/package.nix
+++ b/pkgs/by-name/es/espeak-ng/package.nix
@@ -15,6 +15,7 @@
   pkg-config,
   ronn,
   which,
+  runCommandLocal,
 
   # dependencies
   alsa-plugins,
@@ -63,10 +64,13 @@ let
   };
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "espeak-ng";
   inherit version src;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
     # https://github.com/espeak-ng/espeak-ng/pull/2274
     (fetchpatch {
@@ -134,6 +138,80 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit mbrolaSupport ucd-tools;
+
+    tests = {
+      voices = runCommandLocal "espeak-ng-voices-test" { } ''
+        set -u
+        fail=0
+
+        voices=$(
+          ${lib.getExe finalAttrs.finalPackage} --voices \
+            | tail -n +2 \
+            | awk '{print $5}'
+        )
+
+        mkdir -p "$out"
+        for voice in $voices; do
+          # Replace / with _ for safe filenames in $out
+          safe_name=$(echo "$voice" | tr '/' '_')
+          wav="$out/$safe_name.wav"
+          err="$out/$safe_name.err"
+
+          if ! ${lib.getExe finalAttrs.finalPackage} -v "$voice" "This is a test" -w "$wav" 2>"$err"; then
+            echo "FAIL (exit code): $voice" >&2
+            cat "$err" >&2
+            fail=1
+            continue
+          fi
+
+          size=$(stat -c%s "$wav" 2>/dev/null || echo 0)
+          if [ "$size" -le 44 ]; then
+            echo "FAIL (empty output): $voice" >&2
+            fail=1
+          else
+            echo "OK: $voice" >&2
+          fi
+        done
+
+        exit "$fail"
+      '';
+    }
+    // lib.optionalAttrs mbrolaSupport {
+      mbrolaVoices = runCommandLocal "espeak-ng-mbrola-voices-test" { } ''
+        set -u
+        fail=0
+
+        voices=$(
+          ${lib.getExe finalAttrs.finalPackage} --voices=mb \
+            | tail -n +2 \
+            | awk '{print $5}'
+        )
+
+        mkdir -p "$out"
+        for voice in $voices; do
+          safe_name=$(echo "$voice" | tr '/' '_')
+          wav="$out/$safe_name.wav"
+          err="$out/$safe_name.err"
+
+          if ! ${lib.getExe finalAttrs.finalPackage} -v "$voice" "This is a test" -w "$wav" 2>"$err"; then
+            echo "FAIL (exit code): $voice" >&2
+            cat "$err" >&2
+            fail=1
+            continue
+          fi
+
+          size=$(stat -c%s "$wav" 2>/dev/null || echo 0)
+          if [ "$size" -le 44 ]; then
+            echo "FAIL (empty output): $voice" >&2
+            fail=1
+          else
+            echo "OK: $voice" >&2
+          fi
+        done
+
+        exit "$fail"
+      '';
+    };
   };
 
   meta = {
@@ -145,4 +223,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     mainProgram = "espeak-ng";
   };
-}
+})
diff --git a/pkgs/by-name/mb/mbrola-voices/package.nix b/pkgs/by-name/mb/mbrola-voices/package.nix
index e725df57059c..de681dde2881 100644
--- a/pkgs/by-name/mb/mbrola-voices/package.nix
+++ b/pkgs/by-name/mb/mbrola-voices/package.nix
@@ -24,27 +24,28 @@ let
   };
 in
 
-if (languages == [ ]) then
-  src
-else
-  stdenv.mkDerivation {
-    inherit src;
-
-    postPatch = ''
-      shopt -s extglob
-      pushd data
-      rm -rfv !(${lib.concatStringsSep "|" languages})
-      popd
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir $out
-      cp -R data $out/
-
-      runHook postInstall
-    '';
-
-    inherit pname version meta;
-  }
+stdenv.mkDerivation {
+  inherit src;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = lib.optionalString (languages != [ ]) ''
+    shopt -s extglob
+    pushd data
+    rm -rfv !(${lib.concatStringsSep "|" languages})
+    popd
+  '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/mbrola
+    cp -R data/* $out/share/mbrola
+    runHook postInstall
+  '';
+
+  inherit
+    pname
+    version
+    meta
+    ;
+}
diff --git a/pkgs/by-name/mb/mbrola/package.nix b/pkgs/by-name/mb/mbrola/package.nix
index ace9c75ee231..7d3e0d82a952 100644
--- a/pkgs/by-name/mb/mbrola/package.nix
+++ b/pkgs/by-name/mb/mbrola/package.nix
@@ -29,6 +29,9 @@ let
       hash = "sha256-ZjCl1gx/6sGtpXAYO4sAh6dutjwzClQ7kZoq0WaaBlU=";
     };
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     # required for cross compilation
     makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
@@ -54,7 +57,7 @@ runCommandLocal "${pname}-${version}"
     inherit pname version meta;
   }
   ''
-    mkdir -p "$out/share/mbrola"
-    ln -s '${mbrola-voices}/data' "$out/share/mbrola/voices"
+    mkdir -p "$out/share"
+    ln -s '${mbrola-voices}/share/mbrola' "$out/share/mbrola"
     ln -s '${bin}/bin' "$out/"
   ''
