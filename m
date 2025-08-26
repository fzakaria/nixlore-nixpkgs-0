From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeShellApplication: move shellcheck to passthru test
Date: Tue, 26 Aug 2025 17:40:37 +0000
Message-ID: <437205.patch.3c75d7fb2a9c@nixpkgs.nixlore.dev>
In-Reply-To: <437205@nixpkgs.nixlore.dev>
References: <437205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437205/commits/3c75d7fb2a9c2e9e55d733ef9e0f5d64d0d316c9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 125 ++++++++++--------
 1 file changed, 67 insertions(+), 58 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 645090be02d4..07f286798fbe 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -281,8 +281,7 @@ rec {
       */
       passthru ? { },
       /*
-         The `checkPhase` to run. Defaults to `shellcheck` on supported
-         platforms and `bash -n`.
+         The `checkPhase` to run. Defaults to `bash -n`.
 
          The script path will be given as `$target` in the `checkPhase`.
 
@@ -333,64 +332,74 @@ rec {
       */
       inheritPath ? true,
     }:
-    writeTextFile {
-      inherit
-        name
-        meta
-        passthru
-        derivationArgs
-        ;
-      executable = true;
-      destination = "/bin/${name}";
-      allowSubstitutes = true;
-      preferLocalBuild = false;
-      text = ''
-        #!${runtimeShell}
-        ${lib.concatMapStringsSep "\n" (option: "set -o ${option}") bashOptions}
-      ''
-      + lib.optionalString (runtimeEnv != null) (
-        lib.concatStrings (
-          lib.mapAttrsToList (name: value: ''
-            ${lib.toShellVar name value}
-            export ${name}
-          '') runtimeEnv
+    let
+      finalPackage = writeTextFile {
+        inherit
+          name
+          meta
+          derivationArgs
+          ;
+        executable = true;
+        destination = "/bin/${name}";
+        allowSubstitutes = true;
+        preferLocalBuild = false;
+        text = ''
+          #!${runtimeShell}
+          ${lib.concatMapStringsSep "\n" (option: "set -o ${option}") bashOptions}
+        ''
+        + lib.optionalString (runtimeEnv != null) (
+          lib.concatStrings (
+            lib.mapAttrsToList (name: value: ''
+              ${lib.toShellVar name value}
+              export ${name}
+            '') runtimeEnv
+          )
         )
-      )
-      + lib.optionalString (runtimeInputs != [ ]) ''
-
-        export PATH="${lib.makeBinPath runtimeInputs}${lib.optionalString inheritPath ":$PATH"}"
-      ''
-      + ''
-
-        ${text}
-      '';
+        + lib.optionalString (runtimeInputs != [ ]) ''
 
-      checkPhase =
-        let
-          excludeFlags = lib.optionals (excludeShellChecks != [ ]) [
-            "--exclude"
-            (lib.concatStringsSep "," excludeShellChecks)
-          ];
-          # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
-          # but we still want to use writeShellApplication on those platforms
-          shellcheckCommand = lib.optionalString shellcheck-minimal.compiler.bootstrapAvailable ''
-            # use shellcheck which does not include docs
-            # pandoc takes long to build and documentation isn't needed for just running the cli
-            ${lib.getExe shellcheck-minimal} ${
-              lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)
-            } "$target"
-          '';
-        in
-        if checkPhase == null then
-          ''
-            runHook preCheck
-            ${stdenv.shellDryRun} "$target"
-            ${shellcheckCommand}
-            runHook postCheck
-          ''
-        else
-          checkPhase;
-    };
+          export PATH="${lib.makeBinPath runtimeInputs}${lib.optionalString inheritPath ":$PATH"}"
+        ''
+        + ''
+
+          ${text}
+        '';
+
+        checkPhase =
+          if checkPhase == null then
+            ''
+              runHook preCheck
+              ${stdenv.shellDryRun} "$target"
+              runHook postCheck
+            ''
+          else
+            checkPhase;
+
+        # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
+        passthru = passthru // {
+          tests =
+            (passthru.tests or { })
+            // lib.optionalAttrs shellcheck-minimal.compiler.bootstrapAvailable {
+              shellcheck =
+                let
+                  excludeFlags = lib.optionals (excludeShellChecks != [ ]) [
+                    "--exclude"
+                    (lib.concatStringsSep "," excludeShellChecks)
+                  ];
+                in
+                # use shellcheck which does not include docs
+                # pandoc takes long to build and documentation isn't needed for just running the cli
+                runCommand "${name}-shellcheck" { } ''
+                    ${lib.getExe shellcheck-minimal} ${
+                      lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)
+                    } "${finalPackage}/bin/${name}"
+
+                  mkdir "$out"
+                '';
+            };
+        };
+      };
+    in
+    finalPackage;
 
   # Create a C binary
   # TODO: add to writers? pkgs/build-support/writers
