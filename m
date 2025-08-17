From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: add versionCheckScript parameter
Date: Sun, 17 Aug 2025 09:30:36 +0000
Message-ID: <434354.r3126272017@nixpkgs.nixlore.dev>
In-Reply-To: <434354@nixpkgs.nixlore.dev>
References: <434354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434354#pullrequestreview-3126272017
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## A few general comments:

### It should target `staging`.

### Easier to digest diff

In such cases where the changes include a new conditional branch, it'd be easier to review this if the `versionCheckHook/hook.sh` changes would be split to 2 commits, where the diff of the 1st of which is something like this:

```diff
diff --git c/pkgs/by-name/ve/versionCheckHook/hook.sh w/pkgs/by-name/ve/versionCheckHook/hook.sh
index 4a977fe7a888..72d1744cda66 100644
--- c/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ w/pkgs/by-name/ve/versionCheckHook/hook.sh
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
@@ -38,6 +40,10 @@ versionCheckHook(){
     : "${versionCheckKeepEnvironment:=}"
 
     local cmdProgram cmdArg echoPrefix
+
+    if [[ -n "${versionCheckScript-}" ]]; then
+      echoPrefix="$(_handleCmdOutput "$versionCheckKeepEnvironment" "@bash@" "-c" "$versionCheckScript")"
+    else
     if [[ ! -z "${versionCheckProgram-}" ]]; then
         cmdProgram="$versionCheckProgram"
     elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
@@ -62,14 +68,15 @@ versionCheckHook(){
     fi
     if [[ -z "${versionCheckProgramArg}" ]]; then
         for cmdArg in "--help" "--version"; do
-            echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg" "$versionCheckKeepEnvironment")"
+            echoPrefix="$(_handleCmdOutput "$versionCheckKeepEnvironment" "$cmdProgram" "$cmdArg")"
             if [[ "$echoPrefix" == "Successfully managed to" ]]; then
                 break
             fi
         done
     else
         cmdArg="$versionCheckProgramArg"
-        echoPrefix="$(_handleCmdOutput "$cmdProgram" "$cmdArg" "$versionCheckKeepEnvironment")"
+        echoPrefix="$(_handleCmdOutput "$versionCheckKeepEnvironment" "$cmdProgram" "$cmdArg")"
+    fi
     fi
     if [[ "$echoPrefix" == "Did not" ]]; then
         exit 2
```

The next commit can be a pure bash formatting commit.

### A different API suggestion

Do you think it'd be possible to support a simpler API for multiple arguments? I was thinking of supporting `versionCheckProgramArgsArray` which will take precedence over `versionCheckProgramArg`. I don't like how Bash is pulled there - it is too complex IMO for something which is already almost supported. BTW this would make the diff easier to digest, as you'd simply set differently the `command` Bash array.
