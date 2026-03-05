From: "miruku" <miruku@miruku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.pypcode: init at 3.3.3
Date: Thu, 05 Mar 2026 12:05:46 +0000
Message-ID: <496866.patch.eb2dda47aea7@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/eb2dda47aea7c75c8c35f5cb786aceb1260cd06c
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypcode/default.nix        | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypcode/default.nix

diff --git a/pkgs/development/python-modules/pypcode/default.nix b/pkgs/development/python-modules/pypcode/default.nix
new file mode 100644
index 000000000000..291da656bea2
--- /dev/null
+++ b/pkgs/development/python-modules/pypcode/default.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+  cmake,
+  setuptools,
+  nanobind,
+  furo,
+  ipython,
+  myst-parser,
+  sphinxHook,
+  sphinx-autodoc-typehints,
+  pytestCheckHook,
+  pytest-cov,
+}:
+
+buildPythonPackage rec {
+  pname = "pypcode";
+  version = "3.3.3";
+
+  pyproject = true;
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
+  sphinxBuilders = [
+    "html"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pypcode";
+    rev = "v${version}";
+    hash = "sha256-m3Ee1n6TIbcihTwz1ihpn10gC1YsSlFO17Gj0QVya2A=";
+  };
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    sphinxHook
+    furo
+    ipython
+    myst-parser
+    sphinx-autodoc-typehints
+  ];
+
+  build-system = [
+    cmake
+    setuptools
+    nanobind
+  ];
+
+  # remove source headers
+  postInstall = ''
+    rm -rf $out/${python.sitePackages}/pypcode/{sleigh,zlib}
+    rm -f $out/${python.sitePackages}/pypcode/*.{c,cpp,h,hpp}
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [
+    "pypcode"
+  ];
+
+  preCheck = ''
+    rm -rf pypcode
+  '';
+
+  pytestFlagsArray = [
+    "--no-cov"
+  ];
+
+  meta = with lib; {
+    description = "Machine code disassembly and IR translation library";
+    homepage = "https://api.angr.io/projects/pypcode/en/latest/";
+    changelog = "https://github.com/angr/pypcode/releases";
+    license = with licenses; [
+      bsd2
+      asl20
+      zlib
+    ];
+    maintainers = with maintainers; [ misaka18931 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55dc4a49879f..63dce2bd4b6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14420,6 +14420,8 @@ self: super: with self; {
 
   pypck = callPackage ../development/python-modules/pypck { };
 
+  pypcode = callPackage ../development/python-modules/pypcode { };
+
   pypdf = callPackage ../development/python-modules/pypdf { };
 
   pypdf2 = callPackage ../development/python-modules/pypdf2 { };
