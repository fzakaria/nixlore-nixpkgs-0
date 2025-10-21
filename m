From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] versionCheckHook: consider `NIX_MAIN_PROGRAM` as a fallback for `versionCheckProgram`
Date: Tue, 21 Oct 2025 15:00:13 +0000
Message-ID: <454228.patch.8ff32011b5ae@nixpkgs.nixlore.dev>
In-Reply-To: <454228@nixpkgs.nixlore.dev>
References: <454228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454228/commits/8ff32011b5ae7424118f029faa7ec83c774b0e6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `versionCheckProgram` not be specified, the hook now first defaults to
`$outputBin/bin/$NIX_MAIN_PROGRAM` before considering `$outputBin/bin/$pname`.
Falling back to $pname will also emit a warning now, similar to that of
`lib.getExe`.

(cherry picked from commit 1b92d2f2827098a825c5e1aab0b769505eb3c15a)
---
 pkgs/by-name/ve/versionCheckHook/hook.sh | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index 88a046b552ee..4347bc56ab5b 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -25,18 +25,19 @@ versionCheckHook(){
     echo Executing versionCheckPhase
 
     local cmdProgram cmdArg echoPrefix
-    if [[ -z "${versionCheckProgram-}" ]]; then
-        if [[ -z "${pname-}" ]]; then
-            echo "both \$pname and \$versionCheckProgram are empty, so" \
-                "we don't know which program to run the versionCheckPhase" \
-                "upon" >&2
-            exit 2
-        else
-            cmdProgram="${!outputBin}/bin/$pname"
-        fi
-    else
+    if [[ ! -z "${versionCheckProgram-}" ]]; then
         cmdProgram="$versionCheckProgram"
+    elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
+        cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
+    elif [[ ! -z "${pname-}" ]]; then
+        cmdProgram="${!outputBin}/bin/${pname}"
+    else
+        echo "versionCheckHook: \$NIX_MAIN_PROGRAM, \$versionCheckProgram and \$pname are all empty, so" \
+            "we don't know how to run the versionCheckPhase." \
+            "To fix this, set one of \`meta.mainProgram\` or \`versionCheckProgram\`." >&2
+        exit 2
     fi
+
     if [[ ! -x "$cmdProgram" ]]; then
         echo "versionCheckHook: $cmdProgram was not found, or is not an executable" >&2
         exit 2
