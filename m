From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multiple-outputs.sh: fix with structuredAttrs
Date: Tue, 18 Aug 2026 15:54:23 +0000
Message-ID: <553979.patch.009b2db5bb2a@nixpkgs.nixlore.dev>
In-Reply-To: <553979@nixpkgs.nixlore.dev>
References: <553979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553979/commits/009b2db5bb2a86efe729c805ce6ba455536b9bb7
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variable `propagatedBuildOutputs` was only allowed to be a string,
so when `__structuredAttrs = true` was set, it was incorrectly detected,
especially for empty arrays. Refactor the code to allow it to be either
an array or string.

Closes: #323126
---
 .../setup-hooks/multiple-outputs.sh              | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index cc3ab4816fa2..b744550ea350 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -192,23 +192,25 @@ _multioutPropagateDev() {
         propagaterOutput="$outputFirst"
     fi
 
-    # Default value: propagate binaries, includes and libraries
-    if [ -z "${propagatedBuildOutputs+1}" ]; then
+    local outputsToPropagate=()
+    if declare -p propagatedBuildOutputs &>/dev/null; then
+        concatTo outputsToPropagate propagatedBuildOutputs
+    else
         local po_dirty="$outputBin $outputInclude $outputLib"
         set +o pipefail
-        propagatedBuildOutputs=`echo "$po_dirty" \
+        readarray -t outputsToPropagate < <(echo "$po_dirty" \
             | tr -s ' ' '\n' | grep -v -F "$propagaterOutput" \
-            | sort -u | tr '\n' ' ' `
+            | sort -u )
         set -o pipefail
     fi
 
-    # The variable was explicitly set to empty or we resolved it so
-    if [ -z "$propagatedBuildOutputs" ]; then
+    # Check whether we actually have any outputs to propagate
+    if [[ "${#outputsToPropagate[@]}" -eq 0 ]]; then
         return
     fi
 
     mkdir -p "${!propagaterOutput}"/nix-support
-    for output in $propagatedBuildOutputs; do
+    for output in "${outputsToPropagate[@]}"; do
         echo -n " ${!output}" >> "${!propagaterOutput}"/nix-support/propagated-build-inputs
     done
 }
