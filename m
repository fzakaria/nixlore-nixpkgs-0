From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] patch-shebangs.sh: warn on unpatched shebangs, error on empty search path
Date: Thu, 17 Sep 2026 10:09:00 +0000
Message-ID: <564161.patch.db102cfe1830@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/db102cfe183062dd689023ae7336d86abff750b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A common side effect of enabling strictDeps is unintentionally unpatched shebangs in the output,
which require interpreters to be placed on the HOST_PATH instead of the PATH. This is normally
done by placing the package(s) in buildInputs. A common pattern is not having any buildInputs at all
when (ba)sh shebangs are present. This pattern is common enough that it merits an explicit suggestion.

In the case of nixpkgs, PATH should normally not be empty because $initialPath is populated,
so we can also introduce an error in that case.

Unpatched shebangs merit at least a warning in the default case; if more fine-grained control is
required, dontPatchShebangs and manual invocation is available.
---
 .../setup-hooks/patch-shebangs.sh             | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 07535e272d16..b7d343f144d8 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -24,6 +24,7 @@ fixupOutputHooks+=(patchShebangsAuto)
 
 patchShebangs() {
     local pathName
+    local strict=false
     local update=false
 
     while [[ $# -gt 0 ]]; do
@@ -36,6 +37,10 @@ patchShebangs() {
             pathName=PATH
             shift
             ;;
+        --strict)
+            strict=true
+            shift
+            ;;
         --update)
             update=true
             shift
@@ -85,6 +90,17 @@ patchShebangs() {
             fi
         fi
 
+        nixTalkativeLog "Using $pathName to find candidates for new interpreter line: ${!pathName}"
+
+        if [ -z "${!pathName}" ]; then
+            echo "error: $pathName is empty: cannot find candidates for new interpreter line $oldInterpreterLine"
+            if [ -n $strictDeps ] && [ "$pathName" = HOST_PATH ]; then
+                # This is a common side effect of enabling strictDeps, explicitly mention this
+                echo "note: strictDeps are enabled: candidate packages should be added to buildInputs to appear in $pathName"
+            fi
+            return 1
+        fi
+
         if [[ "$oldPath" == *"/bin/env" ]]; then
             if [[ $arg0 == "-S" ]]; then
                 arg0=${args%% *}
@@ -150,6 +166,17 @@ patchShebangs() {
                 fi
 
                 touch --date "$timestamp" "$f"
+            elif [ -z "$newPath" ]; then
+                if [ "$pathName" = HOST_PATH ] || [ "$strict" = true ]; then
+                    # If we are looking at HOST_PATH, this is a script in the output
+                    # and impurities should be avoided.
+                    # Alternatively, if we force strictness this is an error in any case.
+                    # This is used for example when automatically patching dev output.
+                    echo "error: $f: unable to find replacement for \"$oldInterpreterLine\""
+                    return 1
+                else
+                    echo "warning: $f: unable to find replacement for \"$oldInterpreterLine\""
+                fi
             fi
         fi
     done < <(find "$@" -type f -perm -0100 -print0)
@@ -162,7 +189,7 @@ patchShebangsAuto () {
         # example case of this is sdl2-config. Otherwise, we can just
         # use the runtime path (--host).
         if [[ "$output" != out && "$output" = "$outputDev" ]]; then
-            patchShebangs --build "$prefix"
+            patchShebangs --build --strict "$prefix"
         else
             patchShebangs --host "$prefix"
         fi
