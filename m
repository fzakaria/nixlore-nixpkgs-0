From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.pycec: add propagate-cec test
Date: Mon, 12 Oct 2026 18:21:38 +0000
Message-ID: <573303.patch.e40f8efc6c8a@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303/commits/e40f8efc6c8a85a95b103ab7f0003fe1951c641e
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycec/default.nix           | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/pycec/default.nix b/pkgs/development/python-modules/pycec/default.nix
index 2b6bed26902e..c00ec1cffe74 100644
--- a/pkgs/development/python-modules/pycec/default.nix
+++ b/pkgs/development/python-modules/pycec/default.nix
@@ -5,6 +5,8 @@
   libcec,
   pytestCheckHook,
   setuptools,
+  runCommand,
+  writers,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -35,6 +37,22 @@ buildPythonPackage (finalAttrs: {
     "pycec"
   ];
 
+  # Ideally, failures to propagate cec as an implicit dependency of
+  # pycec would be caught by pythonImportsCheckPhase, but the way it's
+  # currently designed to read the ambient $PYTHONPATH instead of
+  # deriving $PYTHONPATH from $out/nix-support/propagated-build-inputs
+  # may lead to false positives.
+  #
+  # See https://github.com/NixOS/nixpkgs/pull/573303
+  passthru.tests.propagate-cec = runCommand "test-propagate-cec" { } ''
+    ${writers.writePython3 "test-propagate-cec.py" {
+      libraries = [ finalAttrs.finalPackage ];
+      doCheck = false;
+    } "import cec"}
+
+    touch "$out"
+  '';
+
   meta = {
     description = "Python modules to access HDMI CEC devices";
     mainProgram = "pycec";
