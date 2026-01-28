From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] removeReferencesTo: rewrite using replaceVarsWith
Date: Wed, 28 Jan 2026 16:21:13 +0000
Message-ID: <484772.patch.13579012083b@nixpkgs.nixlore.dev>
In-Reply-To: <484772@nixpkgs.nixlore.dev>
References: <484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484772/commits/13579012083b26931130c754c39be7eb41c66f19
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remove-references-to/default.nix          | 27 ++++-----------
 .../remove-references-to/remove-references-to | 34 +++++++++++++++++++
 .../remove-references-to.sh                   | 34 -------------------
 3 files changed, 41 insertions(+), 54 deletions(-)
 create mode 100755 pkgs/build-support/remove-references-to/remove-references-to
 delete mode 100755 pkgs/build-support/remove-references-to/remove-references-to.sh

diff --git a/pkgs/build-support/remove-references-to/default.nix b/pkgs/build-support/remove-references-to/default.nix
index d119a0d507ab..95fa6e402fb8 100644
--- a/pkgs/build-support/remove-references-to/default.nix
+++ b/pkgs/build-support/remove-references-to/default.nix
@@ -5,34 +5,21 @@
 
 {
   lib,
-  stdenvNoCC,
+  replaceVarsWith,
   signingUtils,
-  replaceVars,
+  stdenvNoCC,
   shell ? stdenvNoCC.shell,
 }:
-
-let
-  remove-references-to = replaceVars ./remove-references-to.sh {
+replaceVarsWith {
+  src = ./remove-references-to;
+  replacements = {
     inherit (builtins) storeDir;
     shell = lib.getBin shell + (shell.shellPath or "");
     signingUtils = lib.optionalString (
       stdenvNoCC.targetPlatform.isDarwin && stdenvNoCC.targetPlatform.isAarch64
     ) signingUtils;
   };
-in
-stdenvNoCC.mkDerivation {
-  name = "remove-references-to";
-
-  strictDeps = true;
-  enableParallelBuilding = true;
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install -Dm755 ${remove-references-to} $out/bin/remove-references-to
-  '';
-
+  dir = "bin";
+  isExecutable = true;
   meta.mainProgram = "remove-references-to";
 }
diff --git a/pkgs/build-support/remove-references-to/remove-references-to b/pkgs/build-support/remove-references-to/remove-references-to
new file mode 100755
index 000000000000..e24524d0c574
--- /dev/null
+++ b/pkgs/build-support/remove-references-to/remove-references-to
@@ -0,0 +1,34 @@
+#! @shell@ -e
+
+fixupHooks=()
+
+# References to remove
+targets=()
+while getopts t: o; do
+    case "$o" in
+        t) storeId=$(echo "$OPTARG" | sed -n "s|^@storeDir@/\\([a-z0-9]\{32\}\\)-.*|\1|p")
+           if [ -z "$storeId" ]; then
+               echo "-t argument must be a Nix store path"
+               exit 1
+           fi
+           targets+=("$storeId")
+    esac
+done
+shift $(($OPTIND-1))
+
+# Files to remove the references from
+regions=()
+for i in "$@"; do
+    test ! -L "$i" -a -f "$i" && regions+=("$i")
+done
+
+for target in "${targets[@]}" ; do
+    sed -i -e "s|$target|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" "${regions[@]}"
+done
+
+if [[ -n "@signingUtils@" ]]; then
+    source "@signingUtils@"
+    for region in "${regions[@]}"; do
+        signIfRequired "$region"
+    done
+fi
diff --git a/pkgs/build-support/remove-references-to/remove-references-to.sh b/pkgs/build-support/remove-references-to/remove-references-to.sh
deleted file mode 100755
index e24524d0c574..000000000000
--- a/pkgs/build-support/remove-references-to/remove-references-to.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-#! @shell@ -e
-
-fixupHooks=()
-
-# References to remove
-targets=()
-while getopts t: o; do
-    case "$o" in
-        t) storeId=$(echo "$OPTARG" | sed -n "s|^@storeDir@/\\([a-z0-9]\{32\}\\)-.*|\1|p")
-           if [ -z "$storeId" ]; then
-               echo "-t argument must be a Nix store path"
-               exit 1
-           fi
-           targets+=("$storeId")
-    esac
-done
-shift $(($OPTIND-1))
-
-# Files to remove the references from
-regions=()
-for i in "$@"; do
-    test ! -L "$i" -a -f "$i" && regions+=("$i")
-done
-
-for target in "${targets[@]}" ; do
-    sed -i -e "s|$target|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" "${regions[@]}"
-done
-
-if [[ -n "@signingUtils@" ]]; then
-    source "@signingUtils@"
-    for region in "${regions[@]}"; do
-        signIfRequired "$region"
-    done
-fi
