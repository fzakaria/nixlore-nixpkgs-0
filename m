From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.qiskit: 2.4.1 -> 2.5.2, add maintainer, add tests, replace rec with finalAttrs
Date: Tue, 06 Oct 2026 23:23:45 +0000
Message-ID: <571099.patch.3ab9f315eb3d@nixpkgs.nixlore.dev>
In-Reply-To: <571099@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099/commits/3ab9f315eb3d1328d6ddfc34d6f944bf2acb1978
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit/default.nix         | 55 ++++++++++++-------
 .../python-modules/qiskit/tests.nix           | 38 +++++++++++++
 2 files changed, 72 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/python-modules/qiskit/tests.nix

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 384efdcfd8d9..6e71538433d4 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -3,40 +3,46 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  callPackage,
+
+  # build
+  setuptools,
+  setuptools-rust,
   cargo,
   rustPlatform,
   rustc,
-  libiconv,
+  libiconv, # Darwin
 
+  # runtime dependencies
+  numpy,
+  scipy,
+  rustworkx,
   dill,
+  stevedore,
+  typing-extensions,
+
+  # optional dependencies
   matplotlib,
-  numpy,
-  pillow,
   pydot,
+  pillow,
   pylatexenc,
-  python-constraint,
-  rustworkx,
-  scipy,
   seaborn,
-  setuptools,
-  setuptools-rust,
-  stevedore,
-  symengine,
   sympy,
-  typing-extensions,
   z3-solver,
+  python-constraint2,
+  symengine,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qiskit";
-  version = "2.4.1";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit";
-    tag = version;
-    hash = "sha256-Y5JgapafP3lxR7PMNB7+yDoM6vFvSoMZMrpOE2jeemU=";
+    tag = finalAttrs.version;
+    hash = "sha256-pN2JatI27bX0jEw0Y6QrtFFr+WfO+WMMSBYvKbYrmMg=";
   };
 
   nativeBuildInputs = [
@@ -53,8 +59,8 @@ buildPythonPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src pname version;
-    hash = "sha256-skyZSoYO9XiwQGkgSxRCB3N0+XgDMM5IM9o6KfSG35k=";
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-9pEvbSm28zTtyw20AzEvTCxobtLOPKFM/3DWA2we7S8=";
   };
 
   dependencies = [
@@ -69,8 +75,8 @@ buildPythonPackage rec {
   optional-dependencies = {
     visualization = [
       matplotlib
-      pillow
       pydot
+      pillow
       pylatexenc
       seaborn
       sympy
@@ -79,7 +85,7 @@ buildPythonPackage rec {
       z3-solver
     ];
     csp-layout-pass = [
-      python-constraint
+      python-constraint2
     ];
     qpy-compat = [
       symengine
@@ -87,6 +93,13 @@ buildPythonPackage rec {
     ];
   };
 
+  doCheck = false;
+
+  # qiskit tests depend on qiskit-aer; infinie recursion
+  passthru.tests.withAer = callPackage ./tests.nix {
+    qiskit = finalAttrs.finalPackage;
+  };
+
   pythonImportsCheck = [
     "qiskit"
     "qiskit.circuit"
@@ -103,6 +116,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/QISKit/qiskit/releases";
     changelog = "https://docs.quantum.ibm.com/api/qiskit/release-notes";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chemonke ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/qiskit/tests.nix b/pkgs/development/python-modules/qiskit/tests.nix
new file mode 100644
index 000000000000..1aa67ddde6ed
--- /dev/null
+++ b/pkgs/development/python-modules/qiskit/tests.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  qiskit,
+  qiskit-aer,
+  stestrCheckHook,
+  ddt,
+  coverage,
+  threadpoolctl,
+  hypothesis,
+  ipython,
+}:
+
+buildPythonPackage {
+  pname = "qiskit-tests";
+  inherit (qiskit) version src;
+  pyproject = false;
+
+  dontBuild = true;
+  dontInstall = true;
+
+  nativeCheckInputs = [
+    qiskit
+    qiskit-aer
+    stestrCheckHook
+    ddt
+    coverage
+    threadpoolctl
+    hypothesis
+    ipython
+  ]
+  ++ qiskit.optional-dependencies.visualization
+  ++ qiskit.optional-dependencies.crosstalk-pass
+  ++ qiskit.optional-dependencies.csp-layout-pass;
+
+  preCheck = ''
+    mv qiskit qiskit-source
+  '';
+}
