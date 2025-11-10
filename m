From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mathics3: init at 10.0.1
Date: Mon, 10 Nov 2025 20:51:18 +0000
Message-ID: <460470.patch.4a2e3e39b0a4@nixpkgs.nixlore.dev>
In-Reply-To: <460470@nixpkgs.nixlore.dev>
References: <460470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460470/commits/4a2e3e39b0a4faa3bc49a1acb69af51998e6acbb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathics3/package.nix | 105 +++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ma/mathics3/package.nix

diff --git a/pkgs/by-name/ma/mathics3/package.nix b/pkgs/by-name/ma/mathics3/package.nix
new file mode 100644
index 000000000000..7250dca1bfe5
--- /dev/null
+++ b/pkgs/by-name/ma/mathics3/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mathics3";
+  version = "10.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Mathics3";
+    repo = "mathics-core";
+    tag = finalAttrs.version;
+    hash = "sha256-SRX4aDCGmFHi5wmzuQGWQtSzlcc0f1SVFg8UEIOp9PE=";
+  };
+
+  # Tagged sources carry a development version
+  postPatch = ''
+    substituteInPlace mathics/version.py \
+      --replace-fail '"${finalAttrs.version}dev0"' '"${finalAttrs.version}"'
+  '';
+
+  # Tagged sources lack the generated tables
+  preBuild = ''
+    bash admin-tools/make-JSON-tables.sh
+  '';
+
+  build-system = with python3Packages; [
+    cython
+    mathics3-scanner
+    packaging
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    mathics3-scanner
+    mpmath
+    numpy
+    packaging
+    palettable
+    pillow
+    pint
+    pympler
+    python-dateutil
+    requests
+    scipy
+    setuptools
+    sympy
+    timed-threads
+  ];
+
+  optional-dependencies = with python3Packages; {
+    cython = [ cython ];
+
+    full = [
+      ipywidgets
+      llvmlite
+      lxml
+      psutil
+      pyocr
+      scikit-image
+      unidecode
+      wordcloud
+    ];
+  };
+
+  pythonImportsCheck = [ "mathics" ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ]
+  ++ (with python3Packages; [
+    pexpect
+    pytestCheckHook
+  ]);
+
+  preCheck = ''
+    # Upstream runs its test suite with ASCII output
+    export MATHICS_CHARACTER_ENCODING=ASCII
+    export PATH=$out/bin:$PATH
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  # Mathics creates its config directory under HOME on startup
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  meta = {
+    description = "General-purpose computer algebra system (CAS)";
+    longDescription = ''
+      Mathics3 is a free general-purpose computer algebra system
+      featuring Mathematica®-compatible syntax and functions.
+    '';
+    homepage = "https://mathics.org";
+    changelog = "https://github.com/Mathics3/mathics-core/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "mathics";
+  };
+})
