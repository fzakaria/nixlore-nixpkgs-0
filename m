From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/33] patch-shebangs.sh: make more variables local, do not declare 'f' twice
Date: Thu, 17 Sep 2026 10:08:59 +0000
Message-ID: <564161.patch.f98e0b487ffa@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/f98e0b487ffa6a399221925c2bd861d93469ecda
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..07535e272d16 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -55,13 +55,6 @@ patchShebangs() {
     done
 
     echo "patching script interpreter paths in $@"
-    local f
-    local oldPath
-    local newPath
-    local arg0
-    local args
-    local oldInterpreterLine
-    local newInterpreterLine
 
     if [[ $# -eq 0 ]]; then
         echo "No arguments supplied to patchShebangs" >&2
@@ -69,6 +62,12 @@ patchShebangs() {
     fi
 
     local f
+    local oldPath
+    local newPath
+    local arg0
+    local args
+    local oldInterpreterLine
+    local newInterpreterLine
     while IFS= read -r -d $'\0' f; do
         isScript "$f" || continue
 
@@ -122,13 +121,16 @@ patchShebangs() {
             if [[ -n "$newPath" && "$newPath" != "$oldPath" ]]; then
                 echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
                 # escape the escape chars so that sed doesn't interpret them
+                local escapedInterpreterLine
                 escapedInterpreterLine=${newInterpreterLine//\\/\\\\}
 
                 # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
+                local timestamp
                 timestamp=$(stat --printf "%y" "$f")
 
                 # Manually create temporary file instead of using sed -i
                 # (sed -i on $out/x creates tmpfile /nix/store/x which fails on macos + sandbox)
+                local tmpFile
                 tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
                 sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
 
