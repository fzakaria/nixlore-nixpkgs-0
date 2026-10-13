From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfarranger: fix startup with inherited Python environments
Date: Tue, 13 Oct 2026 10:22:27 +0000
Message-ID: <573552.patch.1e96d55fc7ef@nixpkgs.nixlore.dev>
In-Reply-To: <573552@nixpkgs.nixlore.dev>
References: <573552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573552/commits/1e96d55fc7ef88e15ab438e2354b9ba6576b6425
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfarranger/package.nix | 34 ++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
index 34074b940159..824ada74e46b 100644
--- a/pkgs/by-name/pd/pdfarranger/package.nix
+++ b/pkgs/by-name/pd/pdfarranger/package.nix
@@ -8,6 +8,8 @@
   libhandy,
   gettext,
   stdenv,
+  runCommand,
+  xvfb-run,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -51,10 +53,40 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # incompatible with wrapGAppsHook3
   strictDeps = false;
   dontWrapGApps = true;
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+    "--unset PYTHONPATH"
+    "--unset PYTHONHOME"
+  ];
 
   doCheck = false; # no tests
 
+  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    python-environment =
+      runCommand "pdfarranger-python-environment"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            xvfb-run
+          ];
+          meta.timeout = 60;
+        }
+        ''
+          HOME=$(mktemp -d)
+          export HOME
+          mkdir foreign-python
+          echo 'raise RuntimeError("Imported pikepdf from the inherited Python environment")' > foreign-python/pikepdf.py
+
+          xvfb-run -a pdfarranger --help | grep -F -- '--version'
+          for variable in PYTHONPATH PYTHONHOME; do
+            env "$variable=$PWD/foreign-python" xvfb-run -a pdfarranger --help \
+              | grep -F -- '--version'
+          done
+
+          touch "$out"
+        '';
+  };
+
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Merge or split pdf documents and rotate, crop and rearrange their pages using a graphical interface";
