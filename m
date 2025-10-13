From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbqa: skip failing test
Date: Mon, 13 Oct 2025 11:10:40 +0000
Message-ID: <451639.patch.fca7dd3f16d7@nixpkgs.nixlore.dev>
In-Reply-To: <451639@nixpkgs.nixlore.dev>
References: <451639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451639/commits/fca7dd3f16d797749391e4f501b6e3865ebb72d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbqa/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
index 7f2f12863ee9..f9dd52c2f360 100644
--- a/pkgs/by-name/nb/nbqa/package.nix
+++ b/pkgs/by-name/nb/nbqa/package.nix
@@ -7,6 +7,7 @@
   ruff,
 
   # tests
+  addBinToPathHook,
   versionCheckHook,
 
   nix-update-script,
@@ -51,14 +52,12 @@ let
       tomli
     ];
 
+    # Force using the Ruff executable rather than the Python package
     postPatch = ''
-      # Force using the Ruff executable rather than the Python package
-      substituteInPlace nbqa/__main__.py --replace 'if shell:' 'if shell or main_command == "ruff":'
-    '';
-
-    preCheck = ''
-      # Allow the tests to run `nbqa` itself from the path
-      export PATH="$out/bin":"$PATH"
+      substituteInPlace nbqa/__main__.py \
+        --replace-fail \
+          'if shell:' \
+          'if shell or main_command == "ruff":'
     '';
 
     nativeCheckInputs =
@@ -72,7 +71,10 @@ let
         yapf
       ])
       ++ lib.flatten (lib.attrValues optional-dependencies)
-      ++ [ versionCheckHook ];
+      ++ [
+        addBinToPathHook
+        versionCheckHook
+      ];
     versionCheckProgramArg = "--version";
 
     disabledTests = [
@@ -86,6 +88,9 @@ let
       "test_unable_to_reconstruct_message_pythonpath"
       "test_with_subcommand"
       "test_pylint_works"
+
+      # ruff output has changed and invalidates the snapshot tests (AssertionError)
+      "test_ruff_works"
     ];
 
     disabledTestPaths = [
