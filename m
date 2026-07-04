From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.tinyhtml: init 1.3.0
Date: Sat, 04 Jul 2026 22:49:57 +0000
Message-ID: <538525.patch.00ab60e03a73@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/00ab60e03a7329a951bbabd1ca943dd2f4b8c307
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for pyicloud.
---
 .../python-modules/tinyhtml/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/tinyhtml/default.nix

diff --git a/pkgs/development/python-modules/tinyhtml/default.nix b/pkgs/development/python-modules/tinyhtml/default.nix
new file mode 100644
index 000000000000..1b41c1802129
--- /dev/null
+++ b/pkgs/development/python-modules/tinyhtml/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jinja2,
+  pandas,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tinyhtml";
+  version = "1.3.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "niklasf";
+    repo = "python-tinyhtml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1DPQFszrNsGNEpEl4c1SNdnNfwi3bcHzCrOWdu+dTGA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pandas
+    jinja2
+  ];
+
+  # https://github.com/niklasf/python-tinyhtml/blob/master/tox.ini
+  checkPhase = ''
+    runHook preCheck
+    python -m doctest README.rst
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "tinyhtml"
+  ];
+
+  meta = {
+    description = "Tiny library to safely render compact HTML5 from Python expressions";
+    homepage = "https://github.com/niklasf/python-tinyhtml";
+    changelog = "https://github.com/niklasf/python-tinyhtml/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54ed7f7ed900..f8abd21d0af1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20029,6 +20029,8 @@ self: super: with self; {
 
   tinygrad = callPackage ../development/python-modules/tinygrad { };
 
+  tinyhtml = callPackage ../development/python-modules/tinyhtml { };
+
   tinyhtml5 = callPackage ../development/python-modules/tinyhtml5 { };
 
   tinyio = callPackage ../development/python-modules/tinyio { };
