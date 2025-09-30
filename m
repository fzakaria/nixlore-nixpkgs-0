From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] cygwin-dll-link.sh: init
Date: Tue, 30 Sep 2025 21:31:08 +0000
Message-ID: <447586.patch.a56ff336a78e@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/a56ff336a78ed98c39755c5c982ce8c9d42839f0
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/cygwin-dll-link.sh            | 73 +++++++++++++++++++
 .../development/libraries/openssl/default.nix |  2 +
 .../cygwin/newlib-cygwin/default.nix          | 11 +++
 pkgs/stdenv/generic/make-derivation.nix       | 13 ++++
 4 files changed, 99 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/cygwin-dll-link.sh

diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
new file mode 100644
index 000000000000..d5724794921d
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
@@ -0,0 +1,73 @@
+addLinkDLLPaths() {
+    addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
+    addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
+}
+
+addEnvHooks "$targetOffset" addLinkDLLPaths
+
+addOutputDLLPaths() {
+  for output in $(getAllOutputNames); do
+    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/lib"
+    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/bin"
+  done
+}
+
+postInstallHooks+=(addOutputDLLPaths)
+
+_dllDeps() {
+    "$OBJDUMP" -p "$1" \
+        | sed -n 's/.*DLL Name: \(.*\)/\1/p' \
+        | sort -u
+}
+
+_linkDeps() {
+    local target="$1" dir="$2" check="$3"
+    echo 'target:' "$target"
+    local dll
+    _dllDeps "$target" | while read dll; do
+        echo '  dll:' "$dll"
+        if [[ -e "$dir/$dll" ]]; then continue; fi
+        # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
+        local dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"
+        if [[ -z "$dllPath" ]]; then
+          if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
+             continue
+          fi
+          echo unable to find $dll in $LINK_DLL_FOLDERS >&2
+          exit 1
+        fi
+        echo '    linking to:' "$dllPath"
+        CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
+        # That DLL might have its own (transitive) dependencies,
+        # so add also all DLLs from its directory to be sure.
+        _linkDeps "$dllPath" "$dir" ""
+    done
+}
+
+linkDLLs() {
+  if [ ! -d "$prefix" ]; then return; fi
+  (
+    set -e
+    shopt -s globstar nullglob
+
+    local -a allowedImpureDLLsArray
+    concatTo allowedImpureDLLsArray allowedImpureDLLs
+
+    local -A allowedImpureDLLsMap;
+
+    for dll in "${allowedImpureDLLsArray[@]}"; do
+      allowedImpureDLLsMap[$dll]=1
+    done
+
+    cd "$prefix"
+
+    # Iterate over any DLL that we depend on.
+    local target
+    for target in {bin,libexec}/**/*.{exe,dll}; do
+      [[ ! -f "$target" || ! -x "$target" ]] ||
+        _linkDeps "$target" "$(dirname "$target")" "1"
+    done
+  )
+}
+
+fixupOutputHooks+=(linkDLLs)
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8b3454bf3f6b..2c441a856c02 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -294,6 +294,8 @@ let
           cat ${conf} > $etc/etc/ssl/openssl.cnf
         '';
 
+      allowedImpureDLLs = [ "CRYPT32.dll" ];
+
       postFixup =
         lib.optionalString (!stdenv.hostPlatform.isWindows) ''
           # Check to make sure the main output and the static runtime dependencies
diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index 51352886bcb6..4896640b73ec 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -146,6 +146,17 @@
         ++ lib.optional (stdenvNoLibc.hostPlatform != stdenvNoLibc.buildPlatform) [
           "ac_cv_prog_CC=gcc"
         ];
+
+        allowedImpureDLLs = [
+          "ADVAPI32.dll"
+          "PSAPI.DLL"
+          "NETAPI32.dll"
+          "SHELL32.dll"
+          "USER32.dll"
+          "USERENV.dll"
+          "dbghelp.dll"
+          "ntdll.dll"
+        ];
       }
   )
 )
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 7cd7257db484..8c291ccf4920 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -176,6 +176,7 @@ let
     "disallowedRequisites"
     "allowedReferences"
     "allowedRequisites"
+    "allowedImpureDLLs"
   ];
 
   inherit (stdenv)
@@ -198,6 +199,7 @@ let
     isLinux
     isDarwin
     isWindows
+    isCygwin
     isOpenBSD
     isStatic
     isMusl
@@ -358,6 +360,8 @@ let
       sandboxProfile ? "",
       propagatedSandboxProfile ? "",
 
+      allowedImpureDLLs ? [ ],
+
       hardeningEnable ? [ ],
       hardeningDisable ? [ ],
 
@@ -479,6 +483,7 @@ let
           nativeBuildInputs
           ++ optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
           ++ optional isWindows ../../build-support/setup-hooks/win-dll-link.sh
+          ++ optional isCygwin ../../build-support/setup-hooks/cygwin-dll-link.sh
           ++ optionals doCheck nativeCheckInputs
           ++ optionals doInstallCheck nativeInstallCheckInputs;
 
@@ -701,6 +706,14 @@ let
               __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
             }
           )
+          // optionalAttrs (isWindows || isCygwin) {
+            allowedImpureDLLs =
+              allowedImpureDLLs
+              ++ lib.optionals isCygwin [
+                "KERNEL32.dll"
+                "cygwin1.dll"
+              ];
+          }
           // (
             if !__structuredAttrs then
               makeOutputChecks attrs
