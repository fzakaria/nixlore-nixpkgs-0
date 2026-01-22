From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patch-shebangs: optimize bash implementation
Date: Thu, 22 Jan 2026 15:23:47 +0000
Message-ID: <482713.patch.d244d8caea38@nixpkgs.nixlore.dev>
In-Reply-To: <482713@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713/commits/d244d8caea38297093d8b582091ded7193363048
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Reuse temp file across all files (avoids mktemp per-file overhead)
- Use touch -r instead of stat + touch --date (avoids subshell)
- Use printf/tail instead of sed for shebang replacement
- Print status messages immediately (no buffering)
---
 .../setup-hooks/patch-shebangs.sh             | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..10f44eabb187 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -62,13 +62,18 @@ patchShebangs() {
     local args
     local oldInterpreterLine
     local newInterpreterLine
+    local tmpFile
 
     if [[ $# -eq 0 ]]; then
         echo "No arguments supplied to patchShebangs" >&2
         return 0
     fi
 
-    local f
+    # Create temp files once, reuse for all files (avoids mktemp per-file overhead)
+    tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
+    # shellcheck disable=SC2064
+    trap "rm -f ''${tmpFile@Q} ''${tmpFile@Q}.out" RETURN
+
     while IFS= read -r -d $'\0' f; do
         isScript "$f" || continue
 
@@ -120,34 +125,25 @@ patchShebangs() {
 
         if [[ -n "$oldPath" && ( "$update" == true || "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ) ]]; then
             if [[ -n "$newPath" && "$newPath" != "$oldPath" ]]; then
-                echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
-                # escape the escape chars so that sed doesn't interpret them
-                escapedInterpreterLine=${newInterpreterLine//\\/\\\\}
-
-                # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
-                timestamp=$(stat --printf "%y" "$f")
-
-                # Manually create temporary file instead of using sed -i
-                # (sed -i on $out/x creates tmpfile /nix/store/x which fails on macos + sandbox)
-                tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
-                sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
-
                 # Make original file writable if it is read-only
-                local restoreReadOnly
+                local restoreReadOnly=
                 if [[ ! -w "$f" ]]; then
                     chmod +w "$f"
                     restoreReadOnly=true
                 fi
 
-                # Replace the original file's content with the patched content
-                # (preserving permissions)
-                cat "$tmpFile" > "$f"
-                rm "$tmpFile"
-                if [[ -n "${restoreReadOnly:-}" ]]; then
+                # Preserve timestamp using touch -r (avoids stat subshell)
+                # Write to temp file in $TMPDIR to avoid macOS sandbox issues with /nix/store
+                touch -r "$f" "$tmpFile"
+                { printf '%s\n' "#!$newInterpreterLine"; tail -n +2 "$f"; } > "$tmpFile.out"
+                cat "$tmpFile.out" > "$f"
+                touch -r "$tmpFile" "$f"
+
+                if [[ -n "$restoreReadOnly" ]]; then
                     chmod -w "$f"
                 fi
 
-                touch --date "$timestamp" "$f"
+                echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
             fi
         fi
     done < <(find "$@" -type f -perm -0100 -print0)
