From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agrum: init at 3.3.2
Date: Wed, 18 Nov 2026 07:06:47 +0000
Message-ID: <589780.patch.98ede71f880e@nixpkgs.nixlore.dev>
In-Reply-To: <589780@nixpkgs.nixlore.dev>
References: <589780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589780/commits/98ede71f880e701b33583a1f5344a4ea16416793
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/ag/agrum/package.nix | 116 ++++++++++++++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/ag/agrum/package.nix

diff --git a/pkgs/by-name/ag/agrum/package.nix b/pkgs/by-name/ag/agrum/package.nix
new file mode 100644
index 000000000000..cf17bc8fb5d8
--- /dev/null
+++ b/pkgs/by-name/ag/agrum/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  swig,
+  unixodbc,
+  python3Packages,
+  ctestCheckHook,
+  pythonSupport ? true,
+  withODBC ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "agrum";
+  version = "3.3.2";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "agrumery";
+    repo = "aGrUM";
+    tag = finalAttrs.version;
+    hash = "sha256-rPFs0xIpcXfHW5ZcYdGOGLEcG/aVoW20sOGl+JqObEQ=";
+  };
+
+  # Tests that fail because error messages get a "[pyAgrum] ..." prefix.
+  postPatch = lib.optionalString pythonSupport ''
+    substituteInPlace src/cmake/doctest.agrum.cmake \
+      --replace-fail "COMMAND gumTest)" \
+        "COMMAND gumTest --test-case-exclude=*MicroSystemWithError6,*UnassignedReferenceSlotInsideASlotChain)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals pythonSupport [
+    swig
+    python3Packages.python
+    python3Packages.pythonImportsCheckHook
+  ];
+
+  buildInputs =
+    lib.optionals withODBC [ unixodbc ]
+    ++ lib.optionals pythonSupport [
+      python3Packages.python
+      python3Packages.numpy
+    ];
+
+  propagatedBuildInputs = lib.optionals pythonSupport (
+    with python3Packages;
+    [
+      ipython
+      matplotlib
+      matplotlib-inline
+      numpy
+      pydot
+      scikit-learn
+    ]
+  );
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_NANODBC" withODBC)
+    (lib.cmakeBool "BUILD_PYTHON" pythonSupport)
+  ];
+
+  # The C++ test suite is excluded from the default target.
+  buildFlags = [ "all" ] ++ lib.optionals finalAttrs.doCheck [ "gumTest" ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    ctestCheckHook
+  ]
+  ++ lib.optionals pythonSupport (
+    with python3Packages;
+    [
+      pandas
+      scipy
+    ]
+  );
+
+  # ctest overrides PYTHONPATH for python_quick; nixpkgs' python also reads NIX_PYTHONPATH.
+  preCheck = ''
+    export NIX_PYTHONPATH=$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [
+    "pyagrum"
+    "pyagrum.causal_model"
+    "pyagrum.credal_net"
+    "pyagrum.influence_diagram"
+    "pyagrum.markov_random_field"
+    "pyagrum.prm"
+    "pyagrum.ktbn"
+    "pyagrum.causal"
+  ];
+
+  meta = {
+    description = "C++ library for graphical models";
+    longDescription = ''
+      aGrUM is a C++ library for graphical models. It is designed for easily
+      building applications using graphical models such as Bayesian networks,
+      influence diagrams, credal networks, Markov random fields, decision trees,
+      GAI networks, (Factored) Markov decision processes, etc.
+    '';
+    homepage = "https://pyagrum.gitlab.io/";
+    changelog = "https://gitlab.com/agrumery/aGrUM/-/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      lgpl3Plus
+      mit
+    ];
+    maintainers = with lib.maintainers; [ haansn08 ];
+    platforms = lib.platforms.unix;
+  };
+})
