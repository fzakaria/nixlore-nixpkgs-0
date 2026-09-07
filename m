From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] common-updater-scripts: fix shellcheck lints
Date: Mon, 07 Sep 2026 13:35:56 +0000
Message-ID: <560889.patch.d548c5f6969f@nixpkgs.nixlore.dev>
In-Reply-To: <560889@nixpkgs.nixlore.dev>
References: <560889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560889/commits/d548c5f6969f30226ed4b1dc9a7418299dd81213
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/scripts.nix               |  3 +-
 .../scripts/list-archive-two-levels-versions  |  6 ++--
 pkgs/common-updater/scripts/list-git-tags     |  6 ++--
 pkgs/common-updater/scripts/mark-broken       | 26 +++++++--------
 .../scripts/update-source-version             | 32 +++++++++++--------
 5 files changed, 37 insertions(+), 36 deletions(-)

diff --git a/pkgs/common-updater/scripts.nix b/pkgs/common-updater/scripts.nix
index b2be117262f1..029aeda3dad8 100644
--- a/pkgs/common-updater/scripts.nix
+++ b/pkgs/common-updater/scripts.nix
@@ -90,8 +90,7 @@ stdenvNoCC.mkDerivation {
       runHook postInstall
     '';
 
-  # TODO: fix ShellCheck bugs and enable
-  doCheck = false;
+  doCheck = true;
   nativeCheckInputs = [ shellcheck ];
 
   checkPhase = ''
diff --git a/pkgs/common-updater/scripts/list-archive-two-levels-versions b/pkgs/common-updater/scripts/list-archive-two-levels-versions
index e7c02ed90b06..5ae942e17aca 100755
--- a/pkgs/common-updater/scripts/list-archive-two-levels-versions
+++ b/pkgs/common-updater/scripts/list-archive-two-levels-versions
@@ -40,14 +40,12 @@ fi
 
 # by default set url to the base dir of the first url in src.urls
 if [[ -z "$url" ]]; then
-    url="$(nix-instantiate $systemArg --eval -E \
-               "with import ./. {}; dirOf (dirOf (lib.head $attr_path.src.urls))" \
-            | tr -d '"')"
+    url="$(nix-instantiate --eval --raw -E "with import ./. {}; dirOf (dirOf (lib.head $attr_path.src.urls))")"
 fi
 
 # print a debugging message
 if [[ -n "$file" ]]; then
-    echo "# Listing versions for '$pname' at $url" >> $file
+    echo "# Listing versions for '$pname' at $url" >> "$file"
 fi
 
 # list all major-minor versions from url
diff --git a/pkgs/common-updater/scripts/list-git-tags b/pkgs/common-updater/scripts/list-git-tags
index cf0a52d92274..28cb93df95b1 100755
--- a/pkgs/common-updater/scripts/list-git-tags
+++ b/pkgs/common-updater/scripts/list-git-tags
@@ -40,14 +40,12 @@ fi
 
 # By default we set url to src.url or src.meta.homepage
 if [[ -z "$url" ]]; then
-    url="$(nix-instantiate $systemArg --eval -E \
-               "with import ./. {}; $attr_path.src.meta.homepage or $attr_path.src.url" \
-        | tr -d '"')"
+    url="$(nix-instantiate --raw --eval -E "with import ./. {}; $attr_path.src.meta.homepage or $attr_path.src.url or \"null\"")"
 fi
 
 # print a debugging message
 if [[ -n "$file" ]]; then
-    echo "# Listing tags for '$pname' at $url" >> $file
+    echo "# Listing tags for '$pname' at $url" >> "$file"
 fi
 
 # list all tags from the remote repository
diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
index 7035bee18604..f50ef2012342 100755
--- a/pkgs/common-updater/scripts/mark-broken
+++ b/pkgs/common-updater/scripts/mark-broken
@@ -24,8 +24,8 @@ failMark() {
         local attr=$1
         shift 1
 
-        echo "$attr: $@" >&2
-        echo $attr >> failed-marks.txt
+        printf "%s: %s" "$attr" "$@" >&2
+        echo "$attr" >> failed-marks.txt
 }
 
 usage() {
@@ -56,23 +56,23 @@ function attemptToMarkBroken() {
         local attr=$1
 
         # skip likely to be noisy attrs
-        for badAttr in ${denyAttrList[@]};do
+        for badAttr in "${denyAttrList[@]}"; do
                 if [[ $attr =~ $badAttr ]]; then
-                        failMark $attr "attr contained $badAttr, skipped."
+                        failMark "$attr" "attr contained $badAttr, skipped."
                         return
                 fi
         done
 
-        nixFile=$(nix-instantiate --eval --json -E "with import ./. {}; (builtins.unsafeGetAttrPos \"description\" $attr.meta).file" 2>/dev/null | jq -r .)
+        nixFile=$(nix-instantiate --eval --raw --json -E "with import ./. {}; (builtins.unsafeGetAttrPos \"description\" $attr.meta).file" 2>/dev/null)
         if [[ ! -f "$nixFile" ]]; then
-            failMark $attr "Couldn't locate correct file"
+            failMark "$attr" "Couldn't locate correct file"
             return
         fi
 
         # skip files which are auto-generated
-        for filename in ${denyFileList[@]};do
-                if [[ "$filename" == $(basename $nixFile) ]]; then
-                        failMark $attr "filename matched $filename, skipped."
+        for filename in "${denyFileList[@]}"; do
+                if [[ "$filename" == $(basename "$nixFile") ]]; then
+                        failMark "$attr" "filename matched $filename, skipped."
                         return
                 fi
         done
@@ -84,7 +84,7 @@ function attemptToMarkBroken() {
 
         if cmp -s "$nixFile" "$nixFile.bak"; then
             mv "$nixFile.bak" "$nixFile"
-            failMark $attr "Does it have a meta attribute?"
+            failMark "$attr" "Does it have a meta attribute?"
             return
         fi
 
@@ -92,13 +92,13 @@ function attemptToMarkBroken() {
         markedSuccessfully=$(nix-instantiate --eval -E "with import ./. {}; $attr.meta.broken")
         if [[ "$markedSuccessfully" != "true" ]]; then
             mv "$nixFile.bak" "$nixFile"
-            failMark $attr "$attr.meta.broken doesn't evaluate to true."
+            failMark "$attr" "$attr.meta.broken doesn't evaluate to true."
             return
         fi
 
         rm -f "$nixFile.bak"
 }
 
-for attr in $@; do
-        attemptToMarkBroken $attr
+for attr in "$@"; do
+        attemptToMarkBroken "$attr"
 done
diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index a4eb31550f91..134af35673ef 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -24,7 +24,6 @@ for arg in "$@"; do
     case $arg in
         --system=*)
             system="${arg#*=}"
-            systemArg="--system ${arg#*=}"
         ;;
         --version-key=*)
             versionKey="${arg#*=}"
@@ -79,7 +78,7 @@ else
     requiredArgs=1
 fi
 
-if (( "${#args[*]}" < $requiredArgs )); then
+if (( "${#args[*]}" < requiredArgs )); then
     echo "$scriptName: Too few arguments"
     usage
     exit 1
@@ -99,18 +98,22 @@ if [[ -z "$sourceKey" ]]; then
     sourceKey=src
 fi
 
+do_eval() {
+    nix-instantiate ${system:+--system "$system"} --eval "$@"
+}
+
 # Allow finding packages among flake outputs in repos using flake-compat.
-pname=$(nix-instantiate $systemArg --eval --strict -A "$attr.name" || echo)
+pname=$(do_eval --strict -A "$attr.name" || echo)
 if [[ -z "$pname" ]]; then
     if [[ -z "$system" ]]; then
         system=$(nix-instantiate --eval -E 'builtins.currentSystem' | tr -d '"')
     fi
 
-    pname=$(nix-instantiate $systemArg --eval --strict -A "packages.$system.$attr.name" || echo)
+    pname=$(do_eval --strict -A "packages.$system.$attr.name" || echo)
     if [[ -n "$pname" ]]; then
         attr="packages.$system.$attr"
     else
-        pname=$(nix-instantiate $systemArg --eval --strict -A "legacyPackages.$system.$attr.name" || echo)
+        pname=$(do_eval --strict -A "legacyPackages.$system.$attr.name" || echo)
         if [[ -n "$pname" ]]; then
             attr="legacyPackages.$system.$attr"
         else
@@ -120,22 +123,25 @@ if [[ -z "$pname" ]]; then
 fi
 
 if [[ -z "$nixFile" ]]; then
-    nixFile=$(nix-instantiate $systemArg --eval --strict -A "$attr.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
+    nixFile=$(do_eval --strict -A "$attr.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
     if [[ ! -f "$nixFile" ]]; then
         die "Couldn't evaluate '$attr.meta.position' to locate the .nix file!"
     fi
 
     # flake-compat will return paths in the Nix store, we need to correct for that.
-    possiblyOutPath=$(nix-instantiate $systemArg --eval -E "with $importTree; outPath" 2>/dev/null | tr -d '"')
+    possiblyOutPath=$(do_eval -E "with $importTree; outPath" 2>/dev/null | tr -d '"')
     if [[ -n "$possiblyOutPath" ]]; then
+        # shellcheck disable=SC2001
         outPathEscaped=$(echo "$possiblyOutPath" | sed 's#[$^*\\.[|]#\\&#g')
+        # shellcheck disable=SC2001
         pwdEscaped=$(echo "$PWD" | sed 's#[$^*\\.[|]#\\&#g')
+        # shellcheck disable=SC2001
         nixFile=$(echo "$nixFile" | sed "s|^$outPathEscaped|$pwdEscaped|")
     fi
 fi
 
-oldHashAlgo=$(nix-instantiate $systemArg --eval --strict -E "let pkgs = $importTree; in pkgs.$attr.$sourceKey.drvAttrs.outputHashAlgo or pkgs.$attr.$sourceKey.drvAttrs.outputHash" | tr -d '"' | sed "s/-.*//")
-oldHash=$(nix-instantiate $systemArg --eval --strict -A "$attr.$sourceKey.drvAttrs.outputHash" | tr -d '"')
+oldHashAlgo=$(do_eval --strict -E "let pkgs = $importTree; in pkgs.$attr.$sourceKey.drvAttrs.outputHashAlgo or pkgs.$attr.$sourceKey.drvAttrs.outputHash" | tr -d '"' | sed "s/-.*//")
+oldHash=$(do_eval --strict -A "$attr.$sourceKey.drvAttrs.outputHash" | tr -d '"')
 
 if [[ -z "$oldHashAlgo" || -z "$oldHash" ]]; then
     die "Couldn't evaluate old source hash from '$attr.$sourceKey'!"
@@ -145,7 +151,7 @@ if [[ $(grep --count "$oldHash" "$nixFile") != 1 ]]; then
     die "Couldn't locate old source hash '$oldHash' (or it appeared more than once) in '$nixFile'!"
 fi
 
-oldVersion=$(nix-instantiate $systemArg --eval -E "with $importTree; $attr.${versionKey} or (builtins.parseDrvName $attr.name).version" | tr -d '"')
+oldVersion=$(do_eval -E "with $importTree; $attr.${versionKey} or (builtins.parseDrvName $attr.name).version" | tr -d '"')
 
 if [[ -z "$oldVersion" ]]; then
     die "Couldn't find out the old version of '$attr'!"
@@ -164,7 +170,7 @@ if [[ -z "$ignoreSameVersion" && "$oldVersion" = "$newVersion" ]]; then
 fi
 
 if [[ -n "$newRevision" ]]; then
-    oldRevision=$(nix-instantiate $systemArg --eval -E "with $importTree; $attr.$sourceKey.rev" | tr -d '"')
+    oldRevision=$(do_eval -E "with $importTree; $attr.$sourceKey.rev" | tr -d '"')
     if [[ -z "$oldRevision" ]]; then
         die "Couldn't evaluate source revision from '$attr.$sourceKey'!"
     fi
@@ -224,7 +230,7 @@ fi
 
 # Replace new URL
 if [[ -n "$newUrl" ]]; then
-    oldUrl=$(nix-instantiate $systemArg --eval -E "with $importTree; builtins.elemAt ($attr.$sourceKey.drvAttrs.urls or [ $attr.$sourceKey.url ]) 0" | tr -d '"')
+    oldUrl=$(do_eval -E "with $importTree; builtins.elemAt ($attr.$sourceKey.drvAttrs.urls or [ $attr.$sourceKey.url ]) 0" | tr -d '"')
     if [[ -z "$oldUrl" ]]; then
         die "Couldn't evaluate source url from '$attr.$sourceKey'!"
     fi
@@ -254,7 +260,7 @@ fi
 
 # If new hash not given on the command line, recalculate it ourselves.
 if [[ -z "$newHash" ]]; then
-    nix-build $systemArg --no-out-link -A "$attr.$sourceKey" 2>"$attr.fetchlog" >/dev/null || true
+    nix-build ${system:+--system "$system"} --no-out-link -A "$attr.$sourceKey" 2>"$attr.fetchlog" >/dev/null || true
     # FIXME: use nix-build --hash here once https://github.com/NixOS/nix/issues/1172 is fixed
     newHash=$(
         sed '1,/hash mismatch in fixed-output derivation/d' "$attr.fetchlog" \
