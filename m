From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidyaml: init at 0.15.2
Date: Tue, 21 Jul 2026 11:50:02 +0000
Message-ID: <544194.patch.4435c085fafb@nixpkgs.nixlore.dev>
In-Reply-To: <544194@nixpkgs.nixlore.dev>
References: <544194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544194/commits/4435c085fafbe09091f62f8b95d4b1883c1dfab6
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../python-modules/rapidyaml/default.nix      | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/rapidyaml/default.nix

diff --git a/pkgs/development/python-modules/rapidyaml/default.nix b/pkgs/development/python-modules/rapidyaml/default.nix
new file mode 100644
index 000000000000..1992b336ce7e
--- /dev/null
+++ b/pkgs/development/python-modules/rapidyaml/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  swig,
+  cmake-build-extension,
+  setuptools,
+  setuptools-git,
+  setuptools-scm,
+  deprecation,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rapidyaml";
+  version = "0.15.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "biojppm";
+    repo = "rapidyaml-python";
+    fetchSubmodules = true;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lTLVcB6LJKY2gIg2l8/B/hrl0Cu2Ia5d/I1z6jyZ2KM=";
+  };
+
+  build-system = [
+    setuptools
+    cmake-build-extension
+    setuptools-scm
+    setuptools-git
+    swig
+  ];
+
+  postPatch = ''
+    # pyproject.toml lists "swig" as a Python build requirement (for PyPI installs),
+    # but in Nix swig is a system binary on PATH, not a Python package. Remove it so
+    # pypa/build's dependency check doesn't fail when using --no-isolation.
+    substituteInPlace pyproject.toml \
+      --replace-fail '"swig"' ""
+  '';
+
+  # cmake-build-extension drives the CMake configure step
+  dontUseCmakeConfigure = true;
+
+  dependencies = [ deprecation ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ryml" ];
+
+  meta = {
+    description = "Parse and emit YAML, and do it fast. Python wrapper for the C++ library";
+    homepage = "https://github.com/biojppm/rapidyaml-python";
+    changelog = "https://github.com/biojppm/rapidyaml-python/blob/master/changelog/${finalAttrs.version}.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a48c1f552066..14e45fe16238 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17380,6 +17380,8 @@ self: super: with self; {
 
   rapidocr-onnxruntime = callPackage ../development/python-modules/rapidocr-onnxruntime { };
 
+  rapidyaml = callPackage ../development/python-modules/rapidyaml { };
+
   rapt-ble = callPackage ../development/python-modules/rapt-ble { };
 
   rarfile = callPackage ../development/python-modules/rarfile { inherit (pkgs) libarchive; };
