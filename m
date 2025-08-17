From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] versionCheckHook: add versionCheckScript parameter
Date: Sun, 17 Aug 2025 01:10:44 +0000
Message-ID: <434354.patch.f77a3776d889@nixpkgs.nixlore.dev>
In-Reply-To: <434354@nixpkgs.nixlore.dev>
References: <434354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434354/commits/f77a3776d8895d5d446d8723bc67c31f94a82665
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/versionCheckHook.section.md        |  1 +
 pkgs/by-name/ve/versionCheckHook/hook.sh     | 76 +++++++++++---------
 pkgs/by-name/ve/versionCheckHook/package.nix |  2 +
 3 files changed, 45 insertions(+), 34 deletions(-)

diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
index 229aebc538a5..0e7d84fff145 100644
--- a/doc/hooks/versionCheckHook.section.md
+++ b/doc/hooks/versionCheckHook.section.md
@@ -31,6 +31,7 @@ The variables that this phase control are:
 - `dontVersionCheck`: Disable adding this hook to the [`preInstallCheckHooks`](#ssec-installCheck-phase). Useful if you do want to load the bash functions of the hook, but run them differently.
 - `versionCheckProgram`: The full path to the program that should print the `${version}` string. Defaults to using the first non-empty value `$binary` out of `${NIX_MAIN_PROGRAM}` and `${pname}`, in that order, to build roughly `${placeholder "out"}/bin/$binary`. `${NIX_MAIN_PROGRAM}`'s value comes from `meta.mainProgram`, and does not normally need to be set explicitly. When setting `versionCheckProgram`, using `$out` directly won't work, as environment variables from this variable are not expanded by the hook. Hence using `placeholder "out"` is unavoidable.
 - `versionCheckProgramArg`: The argument that needs to be passed to `versionCheckProgram`. If undefined the hook tries first `--help` and then `--version`. Examples: `version`, `-V`, `-v`.
+- `versionCheckScript`: A bash script to execute instead of `versionCheckProgram versionCheckProgramArg`.
 - `versionCheckKeepEnvironment`: A list of environment variables to keep and pass to the command. Only those variables should be added to this list that are actually required for the version command to work. If it is not feasible to explicitly list all these environment variables you can set this parameter to the special value `"*"` to disable the `--ignore-environment` flag and thus keep all environment variables.
 - `preVersionCheck`: A hook to run before the check is done.
 - `postVersionCheck`: A hook to run after the check is done.
diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index 4a977fe7a888..88cf874b65a9 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -1,15 +1,17 @@
 _handleCmdOutput(){
-    local command=("$1" "$2")
     local versionOutput
 
     local envArgs=()
-    if [[ "$3" != "*" ]]; then
+    if [[ "$1" != "*" ]]; then
       envArgs+=("--ignore-environment")
-      for var in $3; do
+      for var in $1; do
         envArgs+=("$var=${!var}")
       done
     fi
 
+    shift 1
+    local command=("$@")
+
     versionOutput="$(env \
         --chdir=/ \
         --argv0="$(basename "${command[0]}")" \
@@ -37,39 +39,45 @@ versionCheckHook(){
     # Don't keep any environment variables by default
     : "${versionCheckKeepEnvironment:=}"
 
-    local cmdProgram cmdArg echoPrefix
-    if [[ ! -z "${versionCheckProgram-}" ]]; then
-        cmdProgram="$versionCheckProgram"
-    elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
-        cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
-    elif [[ ! -z "${pname-}" ]]; then
-        echo "versionCheckHook: Package \`${pname}\` does not have the \`meta.mainProgram\` attribute." \
-            "We'll assume that the main program has the same name for now, but this behavior is deprecated," \
-            "because it leads to surprising errors when the assumption does not hold." \
-            "If the package has a main program, please set \`meta.mainProgram\` in its definition to make this warning go away." \
-            "Should the binary that outputs the intended version differ from \`meta.mainProgram\`, consider setting \`versionCheckProgram\` instead." >&2
-        cmdProgram="${!outputBin}/bin/${pname}"
-    else
-        echo "versionCheckHook: \$NIX_MAIN_PROGRAM, \$versionCheckProgram and \$pname are all empty, so" \
-            "we don't know how to run the versionCheckPhase." \
-            "To fix this, set one of \`meta.mainProgram\` or \`versionCheckProgram\`." >&2
-        exit 2
-    fi
+    local echoPrefix
 
-    if [[ ! -x "$cmdProgram" ]]; then
-        echo "versionCheckHook: $cmdProgram was not found, or is not an executable" >&2
-        exit 2
-    fi
-    if [[ -z "${versionCheckProgramArg}" ]]; then
-        for cmdArg in "--help" "--version"; do
-            echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg" "$versionCheckKeepEnvironment")"
-            if [[ "$echoPrefix" == "Successfully managed to" ]]; then
-                break
-            fi
-        done
+    if [[ -n "${versionCheckScript-}" ]]; then
+      echoPrefix="$(_handleCmdOutput "$versionCheckKeepEnvironment" "@bash@" "-c" "$versionCheckScript")"
     else
-        cmdArg="$versionCheckProgramArg"
-        echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg" "$versionCheckKeepEnvironment")"
+      local cmdProgram cmdArg
+      if [[ ! -z "${versionCheckProgram-}" ]]; then
+          cmdProgram="$versionCheckProgram"
+      elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
+          cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
+      elif [[ ! -z "${pname-}" ]]; then
+          echo "versionCheckHook: Package \`${pname}\` does not have the \`meta.mainProgram\` attribute." \
+              "We'll assume that the main program has the same name for now, but this behavior is deprecated," \
+              "because it leads to surprising errors when the assumption does not hold." \
+              "If the package has a main program, please set \`meta.mainProgram\` in its definition to make this warning go away." \
+              "Should the binary that outputs the intended version differ from \`meta.mainProgram\`, consider setting \`versionCheckProgram\` instead." >&2
+          cmdProgram="${!outputBin}/bin/${pname}"
+      else
+          echo "versionCheckHook: \$NIX_MAIN_PROGRAM, \$versionCheckProgram and \$pname are all empty, so" \
+              "we don't know how to run the versionCheckPhase." \
+              "To fix this, set one of \`meta.mainProgram\` or \`versionCheckProgram\`." >&2
+          exit 2
+      fi
+
+      if [[ ! -x "$cmdProgram" ]]; then
+          echo "versionCheckHook: $cmdProgram was not found, or is not an executable" >&2
+          exit 2
+      fi
+      if [[ -z "${versionCheckProgramArg}" ]]; then
+          for cmdArg in "--help" "--version"; do
+              echoPrefix="$(_handleCmdOutput "$versionCheckKeepEnvironment" "$cmdProgram" "$cmdArg")"
+              if [[ "$echoPrefix" == "Successfully managed to" ]]; then
+                  break
+              fi
+          done
+      else
+          cmdArg="$versionCheckProgramArg"
+          echoPrefix="$(_handleCmdOutput "$versionCheckKeepEnvironment" "$cmdProgram" "$cmdArg")"
+      fi
     fi
     if [[ "$echoPrefix" == "Did not" ]]; then
         exit 2
diff --git a/pkgs/by-name/ve/versionCheckHook/package.nix b/pkgs/by-name/ve/versionCheckHook/package.nix
index d5039db3f219..2ec0a69ba2d7 100644
--- a/pkgs/by-name/ve/versionCheckHook/package.nix
+++ b/pkgs/by-name/ve/versionCheckHook/package.nix
@@ -1,12 +1,14 @@
 {
   lib,
   makeSetupHook,
+  bash,
 }:
 
 makeSetupHook {
   name = "version-check-hook";
   substitutions = {
     storeDir = builtins.storeDir;
+    bash = lib.getExe bash;
   };
   meta = {
     description = "Lookup for $version in the output of --help and --version";
