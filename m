From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/48] python: test withPackages overrides
Date: Mon, 12 Oct 2026 05:03:03 +0000
Message-ID: <573073.patch.978b6a2566b0@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/978b6a2566b07a74ca631dfec373a86eb0d5b554
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6-Astra xhigh
---
 .../development/interpreters/python/tests.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 2c10f168c93d..bd2ded3d4845 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -189,6 +189,23 @@ let
   # Tests to ensure overriding works as expected.
   overrideTests =
     let
+      pythonEnv = python.pythonOnBuildForHost.withPackages (_: [ ]);
+      postBuildMarker = old: {
+        postBuild = old.postBuild + ''
+          echo preserved > "$out/override-marker"
+        '';
+      };
+      testPostBuild =
+        method:
+        runCommand "${python.name}-with-packages-${method}"
+          {
+            nativeBuildInputs = [ (pythonEnv.${method} postBuildMarker) ];
+          }
+          ''
+            test "$(cat "$(dirname "$(command -v ${python.executable})")/../override-marker")" = preserved
+            touch "$out"
+          '';
+
       extension = self: super: {
         foobar = super.numpy;
       };
@@ -198,6 +215,49 @@ let
     in
     lib.optionalAttrs (python.isPy3k) (
       {
+        with-packages-override =
+          runCommand "${python.name}-with-packages-override"
+            {
+              nativeBuildInputs = [
+                (pythonEnv.override {
+                  makeWrapperArgs = [ "--set PYTHON_ENV_TEST preserved" ];
+                })
+              ];
+            }
+            ''
+              ${python.executable} - <<'PY'
+              import os
+
+              assert os.environ.get("PYTHON_ENV_TEST") == "preserved", "Python environment override was lost"
+              PY
+
+              touch "$out"
+            '';
+
+        with-packages-overrideAttrs = testPostBuild "overrideAttrs";
+
+        with-packages-overrideDerivation = testPostBuild "overrideDerivation";
+
+        with-packages-override-chained =
+          runCommand "${python.name}-with-packages-override-chained"
+            {
+              nativeBuildInputs = [
+                ((pythonEnv.overrideAttrs postBuildMarker).override {
+                  makeWrapperArgs = [ "--set PYTHON_ENV_TEST preserved" ];
+                })
+              ];
+            }
+            ''
+              ${python.executable} - <<'PY'
+              import os
+
+              assert os.environ.get("PYTHON_ENV_TEST") == "preserved", "Python environment override was lost"
+              PY
+
+              test "$(cat "$(dirname "$(command -v ${python.executable})")/../override-marker")" = preserved
+              touch "$out"
+            '';
+
         test-packageOverrides =
           let
             myPython =
