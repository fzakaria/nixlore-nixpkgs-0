From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeShellApplication: add `runShellCheck` argument
Date: Sat, 13 Dec 2025 14:35:09 +0000
Message-ID: <470445.patch.4abfe5e3cbcd@nixpkgs.nixlore.dev>
In-Reply-To: <470445@nixpkgs.nixlore.dev>
References: <470445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470445/commits/4abfe5e3cbcd3f1ecc16f8c11fffbe67c0934d48
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-build-helpers.chapter.md            |  5 +++++
 .../system/activation/activatable-system.nix    |  4 ++--
 pkgs/build-support/testers/lychee.nix           |  3 +--
 pkgs/build-support/trivial-builders/default.nix | 17 ++++++++++-------
 .../test/writeShellApplication.nix              | 10 ++++++++++
 5 files changed, 28 insertions(+), 11 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 590cd691c019..9a09c0a605ec 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -793,6 +793,11 @@ Runtime environment variables can be set with the `runtimeEnv` argument.
 
   _Default behavior:_ run [`shellcheck`](https://github.com/koalaman/shellcheck) (on supported platforms) and `bash -n` (check syntax but don't execute commands).
 
+`runShellCheck` (Bool, _optional_)
+
+: Whether to run `shellcheck` for potential lint errors. Still leaves `bash -n`
+  (syntax error checking) in the `checkPhase`.
+
 `excludeShellChecks` (List of strings, _optional_)
 
 : Checks to exclude when running `shellcheck`.
diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
index 7d1028a79a60..706bd9b097c7 100644
--- a/nixos/modules/system/activation/activatable-system.nix
+++ b/nixos/modules/system/activation/activatable-system.nix
@@ -52,7 +52,7 @@ in
         (pkgs.writeShellApplication {
           name = "activate";
           text = config.system.activationScripts.script;
-          checkPhase = "";
+          runShellCheck = false;
           bashOptions = [ ];
         }).overrideAttrs
           { preferLocalBuild = true; }
@@ -61,7 +61,7 @@ in
         (pkgs.writeShellApplication {
           name = "dry-activate";
           text = config.system.dryActivationScript;
-          checkPhase = "";
+          runShellCheck = false;
           bashOptions = [ ];
         }).overrideAttrs
           { preferLocalBuild = true; }
diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
index eb2ddef13152..8d3809d8b88b 100644
--- a/pkgs/build-support/testers/lychee.nix
+++ b/pkgs/build-support/testers/lychee.nix
@@ -74,8 +74,7 @@ let
         online = writeShellApplication {
           name = "run-lychee-online";
           runtimeInputs = [ finalAttrs.passthru.lychee ];
-          # Comment out to run shellcheck:
-          checkPhase = "";
+          runShellCheck = false;
           text = ''
             site=${finalAttrs.site}
             configFile=${finalAttrs.configFile}
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 0f5eec6a456e..b8fafd42dd5f 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -275,6 +275,7 @@ rec {
       meta ? { },
       passthru ? { },
       checkPhase ? null,
+      runShellCheck ? true,
       excludeShellChecks ? [ ],
       extraShellCheckFlags ? [ ],
       bashOptions ? [
@@ -330,13 +331,15 @@ rec {
           ];
           # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
           # but we still want to use writeShellApplication on those platforms
-          shellcheckCommand = lib.optionalString shellcheck-minimal.compiler.bootstrapAvailable ''
-            # use shellcheck which does not include docs
-            # pandoc takes long to build and documentation isn't needed for just running the cli
-            ${lib.getExe shellcheck-minimal} ${
-              lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)
-            } "$target"
-          '';
+          shellcheckCommand =
+            lib.optionalString (runShellCheck && shellcheck-minimal.compiler.bootstrapAvailable)
+              ''
+                # use shellcheck which does not include docs
+                # pandoc takes long to build and documentation isn't needed for just running the cli
+                ${lib.getExe shellcheck-minimal} ${
+                  lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)
+                } "$target"
+              '';
         in
         if checkPhase == null then
           ''
diff --git a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
index bbf4f5d49da2..6e6a5da8e975 100644
--- a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
+++ b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
@@ -160,6 +160,16 @@ linkFarm "writeShellApplication-tests" {
     '';
   };
 
+  test-run-shell-check = writeShellApplication {
+    name = "test-run-shell-check";
+    runShellCheck = false;
+    text = ''
+      # Triggers SC2016: Expressions don't expand in single quotes, use double
+      # quotes for that.
+      echo '$SHELL'
+    '';
+  };
+
   test-bash-options-pipefail = checkShellApplication {
     name = "test-bash-options-pipefail";
     text = ''
