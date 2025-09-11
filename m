From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cmake: setup-hook.sh: split parseShareDocName
Date: Thu, 11 Sep 2025 11:25:57 +0000
Message-ID: <442017.patch.c69206cc80a4@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017/commits/c69206cc80a49abf7094b49fc9bdf969fac29197
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/setup-hook.sh | 34 ++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 01302284eb4f..5bb89d85f1a3 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -4,6 +4,26 @@ addCMakeParams() {
     addToSearchPath NIXPKGS_CMAKE_PREFIX_PATH $1
 }
 
+# The docdir flag needs to include PROJECT_NAME as per GNU guidelines,
+# try to extract it from CMakeLists.txt.
+parseShareDocName() {
+    local cmakeLists="$cmakeDir/CMakeLists.txt"
+    if [[ -f "$cmakeLists" ]]; then
+        local shareDocName
+        shareDocName="$(grep --only-matching --perl-regexp --ignore-case '\bproject\s*\(\s*"?\K([^[:space:]")]+)' <"$cmakeLists" | head -n1)"
+    fi
+    # The argument sometimes contains garbage or variable interpolation.
+    # When that is the case, let’s fall back to the derivation name.
+    if [[ -z "$shareDocName" ]] || echo "$shareDocName" | grep -q '[^a-zA-Z0-9_+-]'; then
+        if [[ -n "${pname-}" ]]; then
+            shareDocName="$pname"
+        else
+            shareDocName="$(echo "$name" | sed 's/-[^a-zA-Z].*//')"
+        fi
+    fi
+    echo "$shareDocName"
+}
+
 cmakeConfigurePhase() {
     runHook preConfigure
 
@@ -51,19 +71,7 @@ cmakeConfigurePhase() {
     # The docdir flag needs to include PROJECT_NAME as per GNU guidelines,
     # try to extract it from CMakeLists.txt.
     if [[ -z "$shareDocName" ]]; then
-        local cmakeLists="${cmakeDir}/CMakeLists.txt"
-        if [[ -f "$cmakeLists" ]]; then
-            local shareDocName="$(grep --only-matching --perl-regexp --ignore-case '\bproject\s*\(\s*"?\K([^[:space:]")]+)' < "$cmakeLists" | head -n1)"
-        fi
-        # The argument sometimes contains garbage or variable interpolation.
-        # When that is the case, let’s fall back to the derivation name.
-        if [[ -z "$shareDocName" ]] || echo "$shareDocName" | grep -q '[^a-zA-Z0-9_+-]'; then
-            if [[ -n "${pname-}" ]]; then
-                shareDocName="$pname"
-            else
-                shareDocName="$(echo "$name" | sed 's/-[^a-zA-Z].*//')"
-            fi
-        fi
+        shareDocName=$(parseShareDocName)
     fi
 
     # This ensures correct paths with multiple output derivations
