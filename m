From: "midischwarz12" <midischwarz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeWrapper: add --set-from-file option
Date: Fri, 09 Jan 2026 02:07:05 +0000
Message-ID: <478261.patch.cfc40b7aa715@nixpkgs.nixlore.dev>
In-Reply-To: <478261@nixpkgs.nixlore.dev>
References: <478261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478261/commits/cfc40b7aa71583a65a550a630862115011b41c70
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/make-wrapper.sh | 42 +++++++++++--------
 pkgs/test/make-wrapper/default.nix            | 11 +++++
 2 files changed, 36 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 0fb5aac50a7a..5bc42da7dbd6 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -11,23 +11,24 @@ assertExecutable() {
 # makeWrapper EXECUTABLE OUT_PATH ARGS
 
 # ARGS:
-# --argv0        NAME    : set the name of the executed process to NAME
-#                          (if unset or empty, defaults to EXECUTABLE)
-# --inherit-argv0        : the executable inherits argv0 from the wrapper.
-#                          (use instead of --argv0 '$0')
-# --resolve-argv0        : if argv0 doesn't include a / character, resolve it against PATH
-# --set          VAR VAL : add VAR with value VAL to the executable's environment
-# --set-default  VAR VAL : like --set, but only adds VAR if not already set in
-#                          the environment
-# --unset        VAR     : remove VAR from the environment
-# --chdir        DIR     : change working directory (use instead of --run "cd DIR")
-# --run          COMMAND : run command before the executable
-# --add-flag     ARG     : prepend the single argument ARG to the invocation of the executable
-#                          (that is, *before* any arguments passed on the command line)
-# --append-flag  ARG     : append the single argument ARG to the invocation of the executable
-#                          (that is, *after* any arguments passed on the command line)
-# --add-flags    ARGS    : prepend ARGS verbatim to the Bash-interpreted invocation of the executable
-# --append-flags ARGS    : append ARGS verbatim to the Bash-interpreted invocation of the executable
+# --argv0         NAME    : set the name of the executed process to NAME
+#                           (if unset or empty, defaults to EXECUTABLE)
+# --inherit-argv0         : the executable inherits argv0 from the wrapper.
+#                           (use instead of --argv0 '$0')
+# --resolve-argv0         : if argv0 doesn't include a / character, resolve it against PATH
+# --set           VAR VAL : add VAR with value VAL to the executable's environment
+# --set-from-file VAR FILE : add VAR with value from FILE (newlines removed)
+# --set-default   VAR VAL : like --set, but only adds VAR if not already set in
+#                           the environment
+# --unset         VAR     : remove VAR from the environment
+# --chdir         DIR     : change working directory (use instead of --run "cd DIR")
+# --run           COMMAND : run command before the executable
+# --add-flag      ARG     : prepend the single argument ARG to the invocation of the executable
+#                           (that is, *before* any arguments passed on the command line)
+# --append-flag   ARG     : append the single argument ARG to the invocation of the executable
+#                           (that is, *after* any arguments passed on the command line)
+# --add-flags     ARGS    : prepend ARGS verbatim to the Bash-interpreted invocation of the executable
+# --append-flags  ARGS    : append ARGS verbatim to the Bash-interpreted invocation of the executable
 
 # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
 # --suffix
@@ -126,6 +127,13 @@ makeShellWrapper() {
             value="${params[$((n + 2))]}"
             n=$((n + 2))
             echo "export $varName=${value@Q}" >> "$wrapper"
+        elif [[ "$p" == "--set-from-file" ]]; then
+            varName="${params[$((n + 1))]}"
+            value="${params[$((n + 2))]}"
+            n=$((n + 2))
+            printf 'export %s="%s"\n' \
+                "$varName" \
+                "\$(tr -d '\\n' < ${value@Q})" >> "$wrapper"
         elif [[ "$p" == "--set-default" ]]; then
             varName="${params[$((n + 1))]}"
             value="${params[$((n + 2))]}"
diff --git a/pkgs/test/make-wrapper/default.nix b/pkgs/test/make-wrapper/default.nix
index cf2bf1aed7e8..edb0f2b194bd 100644
--- a/pkgs/test/make-wrapper/default.nix
+++ b/pkgs/test/make-wrapper/default.nix
@@ -13,6 +13,7 @@ let
   # Testfiles
   foofile = writeText "foofile" "foo";
   barfile = writeText "barfile" "bar";
+  multilinefile = writeText "multilinefile" "foo\nbar\n";
 
   # Wrapped binaries
   wrappedArgv0 = writeCBin "wrapped-argv0" ''
@@ -89,6 +90,14 @@ runCommand "make-wrapper-test"
           "abc"
         ];
       })
+      (mkWrapperBinary {
+        name = "test-set-from-file";
+        args = [
+          "--set-from-file"
+          "VAR"
+          "${multilinefile}"
+        ];
+      })
       (mkWrapperBinary {
         name = "test-unset";
         args = [
@@ -232,6 +241,8 @@ runCommand "make-wrapper-test"
     + mkTest "test-set-default" "VAR=abc"
     # --set-default doesn"t overwrite the variable
     + mkTest "VAR=foo test-set-default" "VAR=foo"
+    # --set-from-file works (newlines removed)
+    + mkTest "test-set-from-file" "VAR=foobar"
     # --unset works
     + mkTest "VAR=foo test-unset" "VAR="
 
