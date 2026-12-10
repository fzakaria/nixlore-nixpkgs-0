From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.makeScriptWriter: add runtimeInputs and inheritPath
Date: Thu, 10 Dec 2026 15:46:29 +0000
Message-ID: <600384.patch.eb6cd9596200@nixpkgs.nixlore.dev>
In-Reply-To: <600384@nixpkgs.nixlore.dev>
References: <600384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600384/commits/eb6cd9596200f6c5df34baa7112e87fb8ed502a2
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/writers/scripts.nix | 22 +++++++++++++++++++++-
 pkgs/build-support/writers/test.nix    | 22 ++++++++++++++++++++++
 2 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 24673d2bd6ce..54bf191277c4 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -33,6 +33,10 @@ rec {
       : the [interpreter](https://en.wikipedia.org/wiki/Shebang_(Unix)) to use for the script.
     : `check` (String)
       : A command to check the script. For example, this could be a linting check.
+    : `runtimeInputs` (Optional, [Derivation or String], Default: [])
+      : Inputs to add to the script's `$PATH` at runtime, as in [`lib.strings.makeBinPath`](#function-library-lib.strings.makeBinPath).
+    : `inheritPath` (Optional, Boolean, Default: true)
+      : Whether the script will inherit the `PATH` from its parent environment.
     : `makeWrapperArgs` (Optional, [String], Default: [])
       : Arguments forwarded to (`makeWrapper`)[#fun-makeWrapper].
 
@@ -94,6 +98,8 @@ rec {
     {
       interpreter,
       check ? "",
+      runtimeInputs ? [ ],
+      inheritPath ? true,
       makeWrapperArgs ? [ ],
     }:
     nameOrPath: content:
@@ -105,6 +111,20 @@ rec {
       nameIsPath = types.path.check nameOrPath;
       name = last (builtins.split "/" nameOrPath);
       path = if nameIsPath then nameOrPath else "/bin/${name}";
+      pathWrapperArgs =
+        if inheritPath then
+          lib.optionals (runtimeInputs != [ ]) [
+            "--prefix"
+            "PATH"
+            ":"
+            (lib.makeBinPath runtimeInputs)
+          ]
+        else
+          [
+            "--set"
+            "PATH"
+            (lib.makeBinPath runtimeInputs)
+          ];
       # The inner derivation which creates the executable under $out/bin (never at $out directly)
       # This is required in order to support wrapping, as wrapped programs consist of
       # at least two files: the executable and the wrapper.
@@ -112,7 +132,7 @@ rec {
         pkgs.runCommandLocal name
           (
             {
-              inherit makeWrapperArgs;
+              makeWrapperArgs = pathWrapperArgs ++ makeWrapperArgs;
               nativeBuildInputs = [ makeBinaryWrapper ];
               meta.mainProgram = name;
             }
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 894be508c660..aa422948f3c2 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -1,5 +1,6 @@
 {
   haskellPackages,
+  hello,
   lib,
   guile-lib,
   akkuPackages,
@@ -670,6 +671,27 @@ recurseIntoAttrs {
         ''
     );
 
+    runtime-inputs = expectSuccess (
+      writeBash "test-writers-wrapping-runtime-inputs" { runtimeInputs = [ hello ]; } ''
+        if command -v hello > /dev/null && command -v ls > /dev/null; then
+          echo "success"
+        fi
+      ''
+    );
+
+    no-inherit-path = expectSuccess (
+      writeBash "test-writers-wrapping-no-inherit-path"
+        {
+          runtimeInputs = [ hello ];
+          inheritPath = false;
+        }
+        ''
+          if command -v hello > /dev/null && ! command -v ls > /dev/null; then
+            echo "success"
+          fi
+        ''
+    );
+
     no-empty-wrapper =
       let
         bin = writeBashBin "bin" { makeWrapperArgs = [ ]; } "true";
