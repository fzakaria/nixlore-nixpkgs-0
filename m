From: =?utf-8?q?Ruben_B=C3=B8rseth?= <rubbr@sundhedsdata.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.bioutils: init at 0.6.2
Date: Thu, 17 Sep 2026 13:49:11 +0000
Message-ID: <564215.patch.53ad8668f969@nixpkgs.nixlore.dev>
In-Reply-To: <564215@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215/commits/53ad8668f9699c9d43d5d79285074c1119fd743f
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bioutils/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/bioutils/default.nix

diff --git a/pkgs/development/python-modules/bioutils/default.nix b/pkgs/development/python-modules/bioutils/default.nix
new file mode 100644
index 000000000000..0125acc7de72
--- /dev/null
+++ b/pkgs/development/python-modules/bioutils/default.nix
@@ -0,0 +1,62 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  lib,
+  setuptools,
+  attrs,
+  requests,
+  pytestCheckHook,
+  vcrpy,
+  pytest-cov-stub,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "bioutils";
+  version = "0.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "biocommons";
+    repo = "bioutils";
+    tag = finalAttrs.version;
+    hash = "sha256-yrj68Z6F+owzcKvZjdQE+FQLjHHJSSbAkz/XRNbjzos=";
+  };
+
+  # https://github.com/biocommons/bioutils/issues/111
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_scm[toml] ~= 8.1"' '"setuptools_scm[toml]"'
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    attrs
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    vcrpy
+  ];
+
+  disabledTestMarks = [ "network" ];
+
+  disabledTestPaths = [
+    "tests/test_docs.py"
+  ];
+
+  pythonImportsCheck = [ "bioutils" ];
+
+  meta = {
+    changelog = "https://github.com/biocommons/bioutils/releases/tag/${finalAttrs.src.tag}";
+    description = "Common utilities and lookup tables for bioinformatics";
+    homepage = "https://biocommons.org/en/latest/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rub-br ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ddd722841b5b..c9b34dae00b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2445,6 +2445,8 @@ self: super: with self; {
 
   biothings-client = callPackage ../development/python-modules/biothings-client { };
 
+  bioutils = callPackage ../development/python-modules/bioutils { };
+
   bip-utils = callPackage ../development/python-modules/bip-utils { };
 
   bip32 = callPackage ../development/python-modules/bip32 { };
