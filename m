From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulumi.pkgs.mkPulumiPackage: allow extra arguments for Python SDK builds
Date: Thu, 12 Feb 2026 16:33:01 +0000
Message-ID: <489840.patch.36e4fda08d8f@nixpkgs.nixlore.dev>
In-Reply-To: <489840@nixpkgs.nixlore.dev>
References: <489840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489840/commits/36e4fda08d8f64d6f3ec38840280bbfd2cbbbf1b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi/extra/mk-pulumi-package.nix     | 97 ++++++++++---------
 1 file changed, 50 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
index eb03f7df1e19..98f6fb472d63 100644
--- a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
+++ b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
@@ -48,7 +48,7 @@ let
       src,
       version,
       ...
-    }:
+    }@args:
     python3Packages.callPackage (
       {
         buildPythonPackage,
@@ -58,52 +58,55 @@ let
         semver,
         setuptools,
       }:
-      buildPythonPackage {
-        inherit
-          pname
-          meta
-          src
-          version
-          ;
-        pyproject = true;
-
-        sourceRoot = "${src.name}/sdk/python";
-
-        propagatedBuildInputs = [
-          parver
-          pulumi
-          semver
-          setuptools
-        ];
-
-        postPatch = ''
-          if [[ -e "pyproject.toml" ]]; then
-            sed -i \
-              -e 's/^  version = .*/  version = "${version}"/g' \
-              pyproject.toml
-          else
-            sed -i \
-               -e 's/^VERSION = .*/VERSION = "${version}"/g' \
-               -e 's/^PLUGIN_VERSION = .*/PLUGIN_VERSION = "${version}"/g' \
-               setup.py
-          fi
-        '';
-
-        # Auto-generated; upstream does not have any tests.
-        # Verify that the version substitution works
-        checkPhase = ''
-          runHook preCheck
-
-          ${pip}/bin/pip show "${pname}" | grep "Version: ${version}" > /dev/null \
-            || (echo "ERROR: Version substitution seems to be broken"; exit 1)
-
-          runHook postCheck
-        '';
-
-        pythonImportsCheck = [
-          (builtins.replaceStrings [ "-" ] [ "_" ] pname)
-        ];
-      }
+      buildPythonPackage (
+        {
+          inherit
+            pname
+            meta
+            src
+            version
+            ;
+          pyproject = true;
+
+          sourceRoot = "${src.name}/sdk/python";
+
+          propagatedBuildInputs = [
+            parver
+            pulumi
+            semver
+            setuptools
+          ];
+
+          postPatch = ''
+            if [[ -e "pyproject.toml" ]]; then
+              sed -i \
+                -e 's/^  version = .*/  version = "${version}"/g' \
+                pyproject.toml
+            else
+              sed -i \
+                 -e 's/^VERSION = .*/VERSION = "${version}"/g' \
+                 -e 's/^PLUGIN_VERSION = .*/PLUGIN_VERSION = "${version}"/g' \
+                 setup.py
+            fi
+          '';
+
+          # Auto-generated; upstream does not have any tests.
+          # Verify that the version substitution works
+          checkPhase = ''
+            runHook preCheck
+
+            ${pip}/bin/pip show "${pname}" | grep "Version: ${version}" > /dev/null \
+              || (echo "ERROR: Version substitution seems to be broken"; exit 1)
+
+            runHook postCheck
+          '';
+
+          pythonImportsCheck = [
+            (builtins.replaceStrings [ "-" ] [ "_" ] pname)
+          ];
+        }
+        // args
+      )
     ) { };
 in
 {
