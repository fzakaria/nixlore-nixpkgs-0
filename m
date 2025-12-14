From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.gradio: add updateScript
Date: Sun, 14 Dec 2025 03:00:49 +0000
Message-ID: <470595.patch.016457b94c62@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/016457b94c62ee6b924e331723475849530b8631
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradio/default.nix         | 63 ++++++++++++-------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 03872f6ecd5f..1f250fa23a23 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  writeScript,
   writeShellScriptBin,
   gradio,
 
@@ -351,27 +352,47 @@ buildPythonPackage rec {
 
   # Cyclic dependencies are fun!
   # This is gradio without gradio-client and gradio-pdf
-  passthru.sans-reverse-dependencies =
-    (gradio.override (old: {
-      gradio-client = null;
-      gradio-pdf = null;
-    })).overridePythonAttrs
-      (old: {
-        pname = old.pname + "-sans-reverse-dependencies";
-        pythonRemoveDeps = (old.pythonRemoveDeps or [ ]) ++ [ "gradio-client" ];
-        doInstallCheck = false;
-        doCheck = false;
-        preCheck = "";
-        postInstall = ''
-          shopt -s globstar
-          for f in $out/**/*.py; do
-            cp $f "$f"i
-          done
-          shopt -u globstar
-        '';
-        pythonImportsCheck = null;
-        dontCheckRuntimeDeps = true;
-      });
+  passthru = {
+    sans-reverse-dependencies =
+      (gradio.override (old: {
+        gradio-client = null;
+        gradio-pdf = null;
+      })).overridePythonAttrs
+        (old: {
+          pname = old.pname + "-sans-reverse-dependencies";
+          pythonRemoveDeps = (old.pythonRemoveDeps or [ ]) ++ [ "gradio-client" ];
+          doInstallCheck = false;
+          doCheck = false;
+          preCheck = "";
+          postInstall = ''
+            shopt -s globstar
+            for f in $out/**/*.py; do
+              cp $f "$f"i
+            done
+            shopt -u globstar
+          '';
+          pythonImportsCheck = null;
+          dontCheckRuntimeDeps = true;
+        });
+
+    # We can't use gitUpdater, because we need to update the pnpm hash.
+    # And we can't just use nix-update-script, because it often does not fetch
+    # enough tags for the ones we're looking for to show up.
+    updateScript = writeScript "update-python3Packages.gradio" ''
+      #! /usr/bin/env nix-shell
+      #! nix-shell -i bash -p common-updater-scripts coreutils gnugrep gnused nix-update
+
+      tag=$(list-git-tags \
+            | grep "^gradio@" \
+            | sed -e "s,^gradio@,," \
+            | grep -v -E -e ".*-(beta|dev).*" \
+            | sort --reverse --version-sort \
+            | head -n 1 \
+            | tr -d '\n' \
+           )
+      nix-update --version="$tag"
+    '';
+  };
 
   meta = {
     homepage = "https://www.gradio.app/";
