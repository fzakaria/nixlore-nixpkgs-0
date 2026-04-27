From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tests.trivial-builders: add tests for writeTextFile installCheckPhase
Date: Mon, 27 Apr 2026 15:43:38 +0000
Message-ID: <514080.patch.8f6bdd8b0b78@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080/commits/8f6bdd8b0b78cd61f43e7cb3b8c8b24437cbc289
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/test-overriding.nix      |  22 +++-
 .../trivial-builders/test/write-text-file.nix | 100 ++++++++++++++++++
 2 files changed, 118 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
index dbb756579de7..63c979066835 100644
--- a/pkgs/build-support/trivial-builders/test-overriding.nix
+++ b/pkgs/build-support/trivial-builders/test-overriding.nix
@@ -34,8 +34,19 @@ let
   binCase = case: writeShellScriptBin "test-trivial-overriding-bin-${case}" extglobScript;
 
   # building this derivation would fail without overriding
-  textFileCase = writeTextFile {
-    name = "test-trivial-overriding-text-file";
+  textFileCase-postInstallCheck = writeTextFile {
+    name = "test-trivial-overriding-text-file-postInstallCheck";
+    derivationArgs.postInstallCheck = "false";
+    text = ''
+      #!${runtimeShell}
+      echo success
+    '';
+    executable = true;
+  };
+
+  # building this derivation would fail without overriding
+  textFileCase-deprecated-checkPhase = writeTextFile {
+    name = "test-trivial-overriding-text-file-deprecated-checkPhase";
     checkPhase = "false";
     text = ''
       #!${runtimeShell}
@@ -92,13 +103,16 @@ let
     binSucc = mkCase binCase "succ" true;
     binFail = mkCase binCase "fail" true;
     # Check that we can also override plain writeTextFile
-    textFileSuccess = textFileCase.overrideAttrs (_: {
+    textFilePostInstallCheckSucc = textFileCase-postInstallCheck.overrideAttrs (_: {
+      postInstallCheck = "true";
+    });
+    textFileDeprecatedCheckPhaseSucc = textFileCase-deprecated-checkPhase.overrideAttrs (_: {
       checkPhase = "true";
     });
   };
 
   # `runTest` forces nix to build the script of our test case and
-  # run its `checkPhase` which is our main interest. Additionally
+  # run its `installCheckPhase` which is our main interest. Additionally
   # it executes the script and thus makes sure that extglob also
   # works at run time.
   runTest =
diff --git a/pkgs/build-support/trivial-builders/test/write-text-file.nix b/pkgs/build-support/trivial-builders/test/write-text-file.nix
index 83a4b6fe3c31..9b11c7c19b94 100644
--- a/pkgs/build-support/trivial-builders/test/write-text-file.nix
+++ b/pkgs/build-support/trivial-builders/test/write-text-file.nix
@@ -11,6 +11,8 @@
 */
 {
   lib,
+  stdenvNoCC,
+  testers,
   runCommand,
   runtimeShell,
   writeTextFile,
@@ -19,6 +21,40 @@ lib.makeExtensible (
   final:
   let
     veryWeirdName = ''here's a name with some "bad" characters, like spaces and quotes'';
+
+    test-checkPhase-expectedBuildLogEntries = [ "writeTextFile is executing checkPhase." ];
+
+    test-checkPhase-sample = writeTextFile {
+      name = "test-writeTextFile-deprecated-checkPhase-compatibility-sample.txt";
+      text = ''
+        This test expects `writeTextFile` to handle the deprecated `checkPhase` argument compatibly.
+      '';
+      checkPhase = ''
+        echo "${lib.concatLines test-checkPhase-expectedBuildLogEntries}"
+        false
+      '';
+    };
+
+    test-checkPhase-samples = {
+      checkPhase = test-checkPhase-sample;
+    }
+    // lib.genAttrs [ "preCheck" "postCheck" ] (
+      phaseName:
+      test-checkPhase-sample.overrideAttrs (previousAttrs: {
+        name = lib.replaceString "checkPhase" phaseName previousAttrs.name;
+        checkPhase = "";
+        ${phaseName} = previousAttrs.checkPhase;
+      })
+    );
+
+    testNoRepeatScriptText = ''
+      REPEATER="repeat-''${REPEATER-}";
+      echo "\$REPEATER is now $REPEATER"
+      if [[ "$REPEATER" != "repeat-" ]]; then
+        echo "ERROR: ''${name-testNoRepeat}: REPEATER is appended more than once."
+        exit 1
+      fi
+    '';
   in
   lib.recurseIntoAttrs {
 
@@ -76,4 +112,68 @@ lib.makeExtensible (
       '';
     };
   }
+
+  // lib.mergeAttrsList (
+    map
+      (
+        phaseName:
+        {
+          "deprecated-${phaseName}-compatibility" = testers.testBuildFailure' {
+            name = "test-writeTextFile-deprecated-${phaseName}-compatibility";
+            drv = test-checkPhase-samples.${phaseName};
+            expectedBuilderLogEntries = test-checkPhase-expectedBuildLogEntries;
+            script = ''
+              set -x
+              diff -u "$failed/result" <(printf "%s" ${lib.escapeShellArg test-checkPhase-sample.text})
+              set +x
+            '';
+          };
+
+          "deprecated-${phaseName}-no-repeat" = writeTextFile (finalAttrs: {
+            name = "test-writeTextFile-deprecated-${phaseName}-no-repeat";
+            text = ''
+              ${finalAttrs.name}
+            '';
+            checkPhase = testNoRepeatScriptText;
+          });
+
+        }
+        //
+          lib.mapAttrs'
+            (n: v: {
+              name = "deprecated-${phaseName}-mitigated-by-${n}";
+              value = test-checkPhase-samples.${phaseName}.overrideAttrs (previousAttrs: {
+                name = "test-writeTextFile-deprecated-${phaseName}-mitigated-by-${n}";
+                ${phaseName} = v;
+                passthru = previousAttrs.passthru or { } // {
+                  __getDeprecatedCheckPhase-forceThrow = true;
+                };
+              });
+            })
+            {
+              null = null;
+              empty-string = "";
+            }
+      )
+      [
+        "checkPhase"
+        "preCheck"
+        "postCheck"
+      ]
+  )
+  // lib.genAttrs' [ "preCheck" "postCheck" ] (
+    phaseName:
+    let
+      previousName = "deprecated-${phaseName}-no-repeat";
+    in
+    {
+      name = previousName + "-with-checkPhase";
+      value = final.${previousName}.overrideAttrs {
+        checkPhase = ''
+          runHook preCheck
+          runHook postCheck
+        '';
+      };
+    }
+  )
 )
