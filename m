From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetchurl: rework mirrorFile, modernize bash code, add more tests
Date: Fri, 14 Aug 2026 14:15:26 +0000
Message-ID: <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662/commits/0951abd8d2c467ea81ef1c62fd6f4968ce69c2b9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Write all mirror lists directly to file in a format that bash understands:
no need to parse them out of the `set` command. We prefix the variable names
with '_mirror_' to prevent accidental name clashes.

Also, these lists are now arrays on the bash side, so the builder is updated
to treat them as such. This includes hashedMirror (and NIX_HASHED_MIRRORS
is now also split into an array, if used).

Since mirrorListsFile is no longer a derivation, it is no longer affected by things
like strictDeps and __structuredAttrs.

Stringy curlOpts and NIX_CURL_FLAGS are now added to the curl flags array using concatTo.

Move the resolution of the URLs into a function so we can use more local variables
and clean up the code. The NIX_MIRRORS_${site} env variable, if it is set, overrides
the value that would come from _mirror_${site} from the mirrorsListFile otherwise.

Resolve Shellcheck issues except:
* SC1090: can't follow non-constant source
* SC2154: variable referenced but not assigned (anything that comes from
  the NIX_ATTRS_SH_FILE triggers it)
* SC2250: prefer braces around all variables (this is generally not the
  style in scripts in nixpkgs anyway).

Add some more tests - their relevance is noted in their comments.
Also add short descriptions for the other tests.

Rename a test that had a wrong (and duplicate) name and use finalAttrs instead of rec.
---
 pkgs/build-support/fetchurl/builder.sh        | 98 +++++++++++++------
 pkgs/build-support/fetchurl/default.nix       | 24 +++--
 pkgs/build-support/fetchurl/tests.nix         | 93 +++++++++++++++++-
 .../fetchurl/write-mirror-list.sh             |  2 -
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 167 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/build-support/fetchurl/write-mirror-list.sh

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index d679c2b0d128..9a5a8e2f7987 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -1,5 +1,9 @@
 source "$NIX_ATTRS_SH_FILE"
-source $mirrorsFile
+
+# This file will bring variables of the form "_mirror_<mirrorname>" into scope.
+# DO NOT USE the "_mirror" prefix for variables in this script to avoid
+# accidentally clobbering them.
+source "$mirrorsListFile"
 
 # Normalize `curlOpts` as a string.
 # If defined as a list (deprecated), it would be a bash array.
@@ -41,11 +45,8 @@ if [[ -n "${netrcPhase-}" ]]; then
     curl+=(--netrc-file "$PWD/netrc")
 fi
 
-curl+=(
-    "${curlOptsList[@]}"
-    $curlOpts
-    $NIX_CURL_FLAGS
-)
+curl+=("${curlOptsList[@]}")
+concatTo curl curlOpts NIX_CURL_FLAGS
 
 downloadedFile="$out"
 if [ -n "$downloadToTemp" ]; then downloadedFile="$TMPDIR/file"; fi
@@ -60,7 +61,7 @@ tryDownload() {
     success=
 
     # if we get error code 18, resume partial download
-    while [ $curlexit -eq 18 ]; do
+    while [ "$curlexit" -eq 18 ]; do
        # keep this inside an if statement, since on failure it doesn't abort the script
        if "${curl[@]}" -C - --fail "$url" --output "$target" 2> >(tr '\r' '\n'); then
           success=1
@@ -77,8 +78,8 @@ finish() {
 
     set +o noglob
 
-    if [[ $executable == "1" ]]; then
-      chmod +x $downloadedFile
+    if [[ "$executable" == "1" ]]; then
+      chmod +x "$downloadedFile"
     fi
 
     if [ -z "$skipPostFetch" ]; then
@@ -90,12 +91,15 @@ finish() {
 
 
 tryHashedMirrors() {
+    # The hashed mirrors are stored in the mirrorsListFile,
+    # so we have to use the "_mirror_" prefix, the same as for any other mirror
     if test -n "$NIX_HASHED_MIRRORS"; then
-        hashedMirrors="$NIX_HASHED_MIRRORS"
+        IFS=' ' read -r -a _mirror_hashedMirrors <<< "$NIX_HASHED_MIRRORS"
     fi
 
-    for mirror in $hashedMirrors; do
-        url="$mirror/$outputHashAlgo/$outputHash"
+    local mirror
+    for mirror in "${_mirror_hashedMirrors[@]}"; do
+        local url="$mirror/$outputHashAlgo/$outputHash"
         if "${curl[@]}" --retry 0 --connect-timeout "${NIX_CONNECT_TIMEOUT:-15}" \
             --fail --silent --show-error --head "$url" \
             --write-out "%{http_code}" --output /dev/null > code 2> log; then
@@ -125,34 +129,62 @@ tryHashedMirrors() {
 set -o noglob
 
 resolvedUrls=()
-for url in "${urls[@]}"; do
-    if test "${url:0:9}" != "mirror://"; then
-        resolvedUrls+=("$url")
-    else
-        url2="${url:9}"; echo "${url2/\// }" > split; read site fileName < split
-        #varName="mirror_$site"
-        varName="$site" # !!! danger of name clash, fix this
-        if test -z "${!varName}"; then
-            echo "warning: unknown mirror:// site \`$site'"
-        else
-            mirrors=${!varName}
 
-            # Allow command-line override by setting NIX_MIRRORS_$site.
-            varName="NIX_MIRRORS_$site"
-            if test -n "${!varName}"; then mirrors="${!varName}"; fi
+_resolveUrls() {
+    local url
+    for url in "${urls[@]}"; do
+        # Direct URL: just add it and we're done
+        if test "${url:0:9}" != "mirror://"; then
+            resolvedUrls+=("${url}")
+            continue
+        fi
 
-            for url3 in $mirrors; do
-                resolvedUrls+=("$url3$fileName");
-            done
+        # Try to get appropriate mirrors via the sourced mirrorsListFile or
+        # environment variable NIX_MIRROR_site
+        # Start by looking for mirror:// and splitting everything after that
+        # into a site and a path - the site part should lead us to an array
+        # with the URLs, or the appropriate env variable
+        if ! [[ "$url" =~ ^mirror://([^/ ]+)[/]([^ ]+)$ ]]; then
+          echo "error: fetchurl: $name: invalid mirror:// URL format: $url" >&2
+          exit 1
+        fi
+        local site="${BASH_REMATCH[1]}"
+        local filePath="${BASH_REMATCH[2]}"
+
+        # The name of the array containing mirrors for site
+        local varName="_mirror_${site}"
+        # Needed to iterate over the array using an indirect reference
+        local arrName="${varName}[@]"
+        # The environment variable that can potentially override the mirrors
+        local envVarName="NIX_MIRRORS_${site}"
+
+        local mirrorUrls
+        if test -v "${arrName}"; then
+            if test -n "${!envVarName}"; then
+                echo "resolving url via NIX_MIRRORS_${site}"
+                IFS=' ' read -r -a mirrorUrls <<< "${!envVarName}"
+            else
+                mirrorUrls=("${!arrName}")
+            fi
+        else
+            echo "warning: unknown mirror:// site \`${site}'"
+            continue
         fi
-    fi
-done
+
+        local mirrorUrl
+        for mirrorUrl in "${mirrorUrls[@]}"; do
+            resolvedUrls+=("${mirrorUrl}${filePath}");
+        done
+    done
+}
+
+_resolveUrls
 
 # Restore globbing settings
 set +o noglob
 
 if test -n "$showURLs"; then
-    echo "${resolvedUrls[*]}" > $out
+    echo "${resolvedUrls[*]}" > "$out"
     exit 0
 fi
 
@@ -173,6 +205,8 @@ for url in "${resolvedUrls[@]}"; do
            https://gitlab.com/*/-/archive/*)
                echo "warning: archives from GitLab revisions should use fetchFromGitLab"
                ;;
+           *)
+               ;;
        esac
     fi
     tryDownload "$url" "$downloadedFile"
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index cfe3b4338eb9..0fff1c5861e0 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -1,8 +1,5 @@
 {
   lib,
-  buildPackages ? {
-    inherit stdenvNoCC;
-  },
   stdenvNoCC,
   curl, # Note that `curl' may be `null', in case of the native stdenvNoCC.
   cacert ? null,
@@ -24,7 +21,11 @@ let
     isList
     isString
     length
+    mapAttrs'
     match
+    nameValuePair
+    toFile
+    toShellVars
     warn
     ;
   nixpkgsVersion = lib.trivial.release;
@@ -38,15 +39,12 @@ let
   # fetchurl instantiations via environment variables.  This makes the
   # resulting store derivations (.drv files) much smaller, which in
   # turn makes nix-env/nix-instantiate faster.
-  mirrorsFile = buildPackages.stdenvNoCC.mkDerivation (
-    {
-      name = "mirrors-list";
-      strictDeps = true;
-      builder = ./write-mirror-list.sh;
-      preferLocalBuild = true;
-    }
-    // mirrors
-  );
+  mirrorsListFile =
+    let
+      # Add a prefix to the names of the mirrors to avoid variable name clashes in the builder
+      mirrorsPrefixed = mapAttrs' (n: v: nameValuePair ("_mirror_" + n) v) mirrors;
+    in
+    toFile "mirrors-list" (toShellVars mirrorsPrefixed);
 
   # Names of the master sites that are mirrored (i.e., "sourceforge",
   # "gnu", etc.).
@@ -378,7 +376,7 @@ lib.extendMkDerivation {
         curlOptsList
         downloadToTemp
         executable
-        mirrorsFile
+        mirrorsListFile
         postFetch
         showURLs
         ;
diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index c745ec79e75f..cd959a417153 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -61,11 +61,13 @@ let
       );
 in
 {
+  # Tests that we can add curl flags via curlOpts (space separated)
   flag-appending-curlOpts = testFlagAppending {
     name = "test-fetchurl-flag-appending-curlOpts";
     curlOpts = "--foo --bar";
   };
 
+  # Tests that we can add curl flags via curlOptsList
   flag-appending-curlOptsList = testFlagAppending {
     name = "test-fetchurl-flag-appending-curlOptsList";
     curlOptsList = [
@@ -74,6 +76,13 @@ in
     ];
   };
 
+  # Tests that we can add curl flags via NIX_CURL_FLAGS (space separated)
+  flag-appending-curlOptsEnv = testFlagAppending {
+    name = "test-fetchurl-flag-appending-env";
+    derivationArgs.env.NIX_CURL_FLAGS = "--foo --bar";
+  };
+
+  # Tests that we can use the netrcPhase and add curl flags
   flag-appending-netrcPhase-curlOpts = testFlagAppending {
     name = "test-fetchurl-flag-appending-netrcPhase-curlOpts";
     netrcPhase = ''
@@ -82,6 +91,7 @@ in
     '';
   };
 
+  # Tests that we can use the netrcPhase and add curl flags
   flag-appending-netrcPhase-curlOptsList = testFlagAppending {
     name = "test-fetchurl-flag-appending-netrcPhase-curlOptsList";
     netrcPhase = ''
@@ -121,6 +131,47 @@ in
     ];
   };
 
+  # Tests that multiple hashedMirrors are handled correctly
+  multipleHashedMirrors =
+    let
+      fetchurlWithBrokenMirror = fetchurl.override (prevArgs: {
+        hashedMirrors = [ "http://brokenMirror" ] ++ prevArgs.hashedMirrors;
+      });
+    in
+    testers.invalidateFetcherByDrvHash fetchurlWithBrokenMirror {
+      # Make sure that we can only download from hashed mirrors
+      url = "http://broken";
+      # A file with this hash is definitely on tarballs.nixos.org
+      sha256 = "1j1y3cq6ys30m734axc0brdm2q9n2as4h32jws15r7w5fwr991km";
+
+      # No chance
+      curlOptsList = [
+        "--retry"
+        "0"
+      ];
+    };
+
+  # Tests that mirrors provided via NIX_HASHED_MIRRORS are handled correctly
+  # and that env.SSL_CERT_FILE is not clobbered
+  hashedMirrorsFromEnv =
+    let
+      fetchurlWithOnlyEnvMirrors = fetchurl.override { hashedMirrors = [ ]; };
+    in
+    testers.invalidateFetcherByDrvHash fetchurlWithOnlyEnvMirrors {
+      # Make sure that we can only download from hashed mirrors
+      url = "http://broken";
+      # A file with this hash is definitely on tarballs.nixos.org
+      sha256 = "1j1y3cq6ys30m734axc0brdm2q9n2as4h32jws15r7w5fwr991km";
+
+      derivationArgs.env.NIX_HASHED_MIRRORS = "http://brokenMirror https://tarballs.nixos.org";
+
+      # No chance
+      curlOptsList = [
+        "--retry"
+        "0"
+      ];
+    };
+
   # Tests that downloadToTemp works with hashedMirrors
   no-skipPostFetch = testers.invalidateFetcherByDrvHash fetchurl {
     # Make sure that we can only download from hashed mirrors
@@ -141,6 +192,7 @@ in
     # tarballs.nixos.org, which provides pre-built derivation outputs.
   };
 
+  # Tests that showURLs writes the expected URLs to $out
   showURLs-urls-mirrors = testers.invalidateFetcherByDrvHash fetchurl (finalAttrs: {
     name = "test-fetchurl-showURLs-urls-mirrors";
     showURLs = true;
@@ -159,6 +211,7 @@ in
       );
   });
 
+  # Tests that multiple URLs are tried until we find a working one
   urls-simple = testers.invalidateFetcherByDrvHash fetchurl {
     name = "test-fetchurl-urls-simple";
     urls = [
@@ -168,8 +221,9 @@ in
     hash = hello.src.outputHash;
   };
 
-  urls-mirrors = testers.invalidateFetcherByDrvHash fetchurl rec {
-    name = "test-fetchurl-urls-simple";
+  # Tests that build-time resolved URLs are the same as evaluation-resolved URLs
+  urls-mirrors = testers.invalidateFetcherByDrvHash fetchurl (finalAttrs: {
+    name = "test-fetchurl-urls-mirrors";
     urls = [
       "http://broken"
     ]
@@ -178,12 +232,43 @@ in
     postFetch = hello.postFetch or "" + ''
       if ! diff -u ${
         builtins.toFile "urls-resolved-by-eval" (
-          lib.concatStringsSep "\n" (lib.concatMap fetchurl.resolveUrl urls) + "\n"
+          lib.concatStringsSep "\n" (lib.concatMap fetchurl.resolveUrl finalAttrs.urls) + "\n"
         )
       } <(printf '%s\n' "''${resolvedUrls[@]}"); then
         echo "ERROR: fetchurl: build-time-resolved URLs \`urls' differ from the evaluation-resolved URLs." >&2
         exit 1
       fi
     '';
-  };
+  });
+
+  # Tests that alternative mirror URLs can be provided via the NIX_MIRRORS_* environment variables.
+  # NIX_MIRRORS_ variables for known mirrors are added to impureEnvVars.
+  urls-env-mirrors = testers.invalidateFetcherByDrvHash fetchurl (finalAttrs: {
+    name = "test-fetchurl-urls-env-mirrors";
+    inherit (hello.src) urls;
+    hash = hello.src.outputHash;
+    derivationArgs.env = {
+      # Two mirrors taken from the mirrors.nix file
+      NIX_MIRRORS_gnu = toString [
+        "https://ftp.nluug.nl/pub/gnu/"
+        "https://mirrors.kernel.org/gnu/"
+      ];
+    };
+
+    curlOptsList = [
+      "--retry"
+      "0"
+    ];
+
+    postFetch = hello.postFetch or "" + ''
+      if ! diff -u ${builtins.toFile "urls-resolved-by-hand" ''
+        https://ftp.nluug.nl/pub/gnu/hello/hello-${hello.version}.tar.gz
+        https://mirrors.kernel.org/gnu/hello/hello-${hello.version}.tar.gz
+      ''} <(printf '%s\n' "''${resolvedUrls[@]}"); then
+        echo "ERROR: fetchurl: build-time-resolved URLs \`urls' differ from the manually resolved URLs." >&2
+        exit 1
+      fi
+    '';
+  });
+
 }
diff --git a/pkgs/build-support/fetchurl/write-mirror-list.sh b/pkgs/build-support/fetchurl/write-mirror-list.sh
deleted file mode 100644
index 8f5e710a435a..000000000000
--- a/pkgs/build-support/fetchurl/write-mirror-list.sh
+++ /dev/null
@@ -1,2 +0,0 @@
-# !!! this is kinda hacky.
-set | grep -E '^[a-zA-Z]+=.*://' > $out
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1146b8e5882d..f6da8a20bd7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -563,7 +563,7 @@ with pkgs;
       buildPackages.fetchurl # No need to do special overrides twice,
     else
       makeOverridable (import ../build-support/fetchurl) {
-        inherit lib stdenvNoCC buildPackages;
+        inherit lib stdenvNoCC;
         inherit cacert;
         inherit (config) hashedMirrors rewriteURL;
         curl = buildPackages.curlMinimal.override (old: rec {
