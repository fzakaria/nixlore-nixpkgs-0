From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nukeReferences: rewrite using replaceVarsWith
Date: Wed, 28 Jan 2026 16:21:12 +0000
Message-ID: <484772.patch.31cb1cec008d@nixpkgs.nixlore.dev>
In-Reply-To: <484772@nixpkgs.nixlore.dev>
References: <484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484772/commits/31cb1cec008deac5e84c635344d51f0bd839e95f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/nuke-references/default.nix | 26 ++++-----------
 pkgs/build-support/nuke-references/nuke-refs  | 32 +++++++++++++++++++
 .../nuke-references/nuke-refs.sh              | 32 -------------------
 3 files changed, 39 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/build-support/nuke-references/nuke-refs
 delete mode 100644 pkgs/build-support/nuke-references/nuke-refs.sh

diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
index de073598380f..6eab2ecb7144 100644
--- a/pkgs/build-support/nuke-references/default.nix
+++ b/pkgs/build-support/nuke-references/default.nix
@@ -5,14 +5,15 @@
 
 {
   lib,
-  stdenvNoCC,
+  replaceVarsWith,
   perl,
   signingUtils,
-  replaceVars,
+  stdenvNoCC,
   shell ? stdenvNoCC.shell,
 }:
-let
-  nuke-refs = replaceVars ./nuke-refs.sh {
+replaceVarsWith {
+  src = ./nuke-refs;
+  replacements = {
     inherit perl; # FIXME: get rid of perl dependency.
     inherit (builtins) storeDir;
     shell = lib.getBin shell + (shell.shellPath or "");
@@ -20,20 +21,7 @@ let
       stdenvNoCC.targetPlatform.isDarwin && stdenvNoCC.targetPlatform.isAarch64
     ) signingUtils;
   };
-in
-stdenvNoCC.mkDerivation {
-  name = "nuke-references";
-
-  strictDeps = true;
-  enableParallelBuilding = true;
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install -Dm755 ${nuke-refs} $out/bin/nuke-refs
-  '';
-
+  dir = "bin";
+  isExecutable = true;
   meta.mainProgram = "nuke-refs";
 }
diff --git a/pkgs/build-support/nuke-references/nuke-refs b/pkgs/build-support/nuke-references/nuke-refs
new file mode 100644
index 000000000000..8a5a65973fca
--- /dev/null
+++ b/pkgs/build-support/nuke-references/nuke-refs
@@ -0,0 +1,32 @@
+#! @shell@
+
+fixupHooks=()
+
+if [[ -n "@signingUtils@" ]]; then
+    source "@signingUtils@"
+fi
+
+excludes=""
+while getopts e: o; do
+    case "$o" in
+        e) storeId=$(echo "$OPTARG" | @perl@/bin/perl -ne "print \"\$1\" if m|^\Q@storeDir@\E/([a-z0-9]{32})-.*|")
+           if [ -z "$storeId" ]; then
+               echo "-e argument must be a Nix store path"
+               exit 1
+           fi
+           excludes="$excludes(?!$storeId)"
+        ;;
+    esac
+done
+shift $(($OPTIND-1))
+
+for i in "$@"; do
+    if test ! -L "$i" -a -f "$i"; then
+        cat "$i" | @perl@/bin/perl -pe "s|\Q@storeDir@\E/$excludes[a-z0-9]{32}-|@storeDir@/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" > "$i.tmp"
+        if test -x "$i"; then chmod +x "$i.tmp"; fi
+        mv "$i.tmp" "$i"
+        if [[ -n "@signingUtils@" ]]; then
+            signIfRequired "$i"
+        fi
+    fi
+done
diff --git a/pkgs/build-support/nuke-references/nuke-refs.sh b/pkgs/build-support/nuke-references/nuke-refs.sh
deleted file mode 100644
index 8a5a65973fca..000000000000
--- a/pkgs/build-support/nuke-references/nuke-refs.sh
+++ /dev/null
@@ -1,32 +0,0 @@
-#! @shell@
-
-fixupHooks=()
-
-if [[ -n "@signingUtils@" ]]; then
-    source "@signingUtils@"
-fi
-
-excludes=""
-while getopts e: o; do
-    case "$o" in
-        e) storeId=$(echo "$OPTARG" | @perl@/bin/perl -ne "print \"\$1\" if m|^\Q@storeDir@\E/([a-z0-9]{32})-.*|")
-           if [ -z "$storeId" ]; then
-               echo "-e argument must be a Nix store path"
-               exit 1
-           fi
-           excludes="$excludes(?!$storeId)"
-        ;;
-    esac
-done
-shift $(($OPTIND-1))
-
-for i in "$@"; do
-    if test ! -L "$i" -a -f "$i"; then
-        cat "$i" | @perl@/bin/perl -pe "s|\Q@storeDir@\E/$excludes[a-z0-9]{32}-|@storeDir@/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" > "$i.tmp"
-        if test -x "$i"; then chmod +x "$i.tmp"; fi
-        mv "$i.tmp" "$i"
-        if [[ -n "@signingUtils@" ]]; then
-            signIfRequired "$i"
-        fi
-    fi
-done
