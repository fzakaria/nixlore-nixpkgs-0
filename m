From: "rdk31" <rdk31@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.starfile: init at 0.5.13
Date: Sun, 19 Jul 2026 17:53:23 +0000
Message-ID: <543565.patch.ab65a38c3d45@nixpkgs.nixlore.dev>
In-Reply-To: <543565@nixpkgs.nixlore.dev>
References: <543565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543565/commits/ab65a38c3d4535a4d13258c1ff23a45c3bb17dda
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/starfile/default.nix       | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/starfile/default.nix

diff --git a/pkgs/development/python-modules/starfile/default.nix b/pkgs/development/python-modules/starfile/default.nix
new file mode 100644
index 000000000000..97ecdca4f31f
--- /dev/null
+++ b/pkgs/development/python-modules/starfile/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  numpy,
+  pandas,
+  pyarrow,
+
+  # tests
+  typing-extensions,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "starfile";
+  version = "0.5.13";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "teamtomo";
+    repo = "starfile";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-klGGDvfRIBAwUoPvEG5qYukzWO94otUmBoMIkjf307I=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  nativeCheckInputs = [
+    typing-extensions
+    pytestCheckHook
+  ];
+
+  dependencies = [
+    numpy
+    pandas
+    pyarrow
+  ];
+
+  disabledTestPaths = [
+    # These tests assume string columns use the NumPy object dtype.
+    # Pandas 3 now uses StringDtype instead.
+    "tests/test_parsing.py::test_quote_loop"
+    "tests/test_parsing.py::test_parse_as_string"
+
+    # recent Pandas may return a read-only array from .values, which breaks the test
+    "tests/test_parsing.py::test_parse_na"
+  ];
+
+  pythonImportsCheck = [ "starfile" ];
+
+  meta = {
+    changelog = "https://github.com/teamtomo/starfile/releases/tag/v${finalAttrs.version}";
+    description = "STAR file I/O in Python";
+    homepage = "https://teamtomo.org/starfile";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rdk31 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..20d75a78f0fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19499,6 +19499,8 @@ self: super: with self; {
 
   stanza = callPackage ../development/python-modules/stanza { };
 
+  starfile = callPackage ../development/python-modules/starfile { };
+
   starkbank-ecdsa = callPackage ../development/python-modules/starkbank-ecdsa { };
 
   starlette = callPackage ../development/python-modules/starlette { };
