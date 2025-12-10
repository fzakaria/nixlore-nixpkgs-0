From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smolagents: split pytest checks to passthru.tests
Date: Wed, 10 Dec 2025 09:54:12 +0000
Message-ID: <469544.patch.b130c102f291@nixpkgs.nixlore.dev>
In-Reply-To: <469544@nixpkgs.nixlore.dev>
References: <469544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469544/commits/b130c102f291d712ccd4831b58b02fadc508eb35
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce closure size by splitting tests,
as the tests depends on optional-dependencies.
---
 .../python-modules/smolagents/default.nix     | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index 174d4313b5be..f4c80566791e 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -50,7 +50,7 @@
   wikipedia-api,
 }:
 
-buildPythonPackage rec {
+(buildPythonPackage rec {
   pname = "smolagents";
   version = "1.21.3";
   pyproject = true;
@@ -122,6 +122,11 @@ buildPythonPackage rec {
     # ];
   });
 
+  # Split install checks to `passthru.tests.pytest-check`
+  # as it depends on `optional-dependencies`,
+  # which contains huge stuff like the GUI library `python3Packages.gradio`.
+  doCheck = false;
+
   nativeCheckInputs = [
     ipython
     pytest-datadir
@@ -179,4 +184,16 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+}).overrideAttrs
+  (
+    finalAttrs: previousAttrs: {
+      passthru = previousAttrs.passthru // {
+        tests = previousAttrs.passthru.tests or { } // {
+          pytest-check = finalAttrs.overrideAttrs {
+            # buildPythonPackage maps doCheck to doInstallCheck.
+            doInstallCheck = true;
+          };
+        };
+      };
+    }
+  )
