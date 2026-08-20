From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.torchlensmaker: init at 0.0.14
Date: Thu, 20 Aug 2026 11:33:49 +0000
Message-ID: <554670.patch.8a6081a63cc8@nixpkgs.nixlore.dev>
In-Reply-To: <554670@nixpkgs.nixlore.dev>
References: <554670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554670/commits/8a6081a63cc8be1b01ddeb28e0e8a2c7d0a9e79b
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: `DeepSeek V4 Flash Free` in fixing the Jupyter widget
---
 .../python-modules/torchlensmaker/default.nix | 112 ++++++++++++++++++
 .../torchlensmaker/tests/default.nix          |  15 +++
 .../torchlensmaker/tests/landscape.py         |  21 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 150 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchlensmaker/default.nix
 create mode 100644 pkgs/development/python-modules/torchlensmaker/tests/default.nix
 create mode 100644 pkgs/development/python-modules/torchlensmaker/tests/landscape.py

diff --git a/pkgs/development/python-modules/torchlensmaker/default.nix b/pkgs/development/python-modules/torchlensmaker/default.nix
new file mode 100644
index 000000000000..0b6db3a677f5
--- /dev/null
+++ b/pkgs/development/python-modules/torchlensmaker/default.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  indicio,
+  ipython,
+  jaxtyping,
+  matplotlib,
+  tlmviewer,
+  torchimplicit,
+
+  # tests
+  onnxruntime,
+  onnxscript,
+  pytestCheckHook,
+
+  # passthru
+  callPackage,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "torchlensmaker";
+  version = "0.0.14";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "victorpoughon";
+    repo = "torchlensmaker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B9gjBo8piV9wNIDhV0YWV3nBtCgZlcMZ22KJ92Wn3lc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/torchlensmaker";
+
+  postPatch = ''
+    # Fix Jupyter widget: unpkg serves the UMD build for the bare URL,
+    # which has no ESM default export. Point at the ES module bundle and
+    # defend against a missing default export.
+    substituteInPlace src/torchlensmaker/viewer/script_template.js \
+      --replace-fail \
+        'https://unpkg.com/tlmviewer@''${version}' \
+        'https://unpkg.com/tlmviewer@''${version}/dist/tlmviewer-''${version}.es.js' \
+      --replace-fail \
+        'const tlmviewer = module.default;' \
+        'const tlmviewer = module.default ?? module;'
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    indicio
+    ipython
+    jaxtyping
+    matplotlib
+    tlmviewer
+    torchimplicit
+  ];
+
+  pythonRelaxDeps = [
+    "matplotlib"
+  ];
+
+  pythonImportsCheck = [
+    "torchlensmaker"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    onnxruntime
+    onnxscript
+  ];
+
+  passthru = {
+    tests = callPackage ./tests { };
+
+    # nix-shell -A python3Packages.torchlensmaker.pyEnv
+    pyEnv = python.withPackages (
+      ps: with ps; [
+        ipython
+        jupyter
+        torchlensmaker
+      ]
+    );
+  };
+
+  meta = {
+    description = "Python library for modeling and designing optical systems";
+    longDescription = ''
+      Torch Lens Maker is an open-source Python library for differentiable
+      geometric optics based on [PyTorch](https://pytorch.org/).
+
+      The goal of the project is to be able to design complex real-world
+      optical systems (lenses, mirrors, etc.) using modern computer code and
+      state-of-the art numerical optimization.
+    '';
+    homepage = "https://github.com/victorpoughon/torchlensmaker";
+    changelog = "https://github.com/victorpoughon/torchlensmaker/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/development/python-modules/torchlensmaker/tests/default.nix b/pkgs/development/python-modules/torchlensmaker/tests/default.nix
new file mode 100644
index 000000000000..b83f2ed67ea9
--- /dev/null
+++ b/pkgs/development/python-modules/torchlensmaker/tests/default.nix
@@ -0,0 +1,15 @@
+{
+  runCommand,
+  torchlensmaker,
+}:
+
+runCommand "test-torchlensmaker"
+  {
+    nativeBuildInputs = [
+      torchlensmaker.pyEnv
+    ];
+  }
+  ''
+    python ${./landscape.py}
+    mv landscape.json $out
+  ''
diff --git a/pkgs/development/python-modules/torchlensmaker/tests/landscape.py b/pkgs/development/python-modules/torchlensmaker/tests/landscape.py
new file mode 100644
index 000000000000..14f8b3bb5695
--- /dev/null
+++ b/pkgs/development/python-modules/torchlensmaker/tests/landscape.py
@@ -0,0 +1,21 @@
+import torchlensmaker as tlm
+
+optics = tlm.Sequential(
+    tlm.ObjectAtInfinity(beam_diameter=10, angular_size=20),
+    tlm.Gap(15),
+    tlm.RefractiveSurface(
+        tlm.SphereByCurvature(diameter=25, C=1 / -45.0), materials=("air", "BK7")
+    ),
+    tlm.Gap(3),
+    tlm.RefractiveSurface(
+        tlm.SphereByCurvature(diameter=25, C=tlm.parameter(1 / -20)),
+        materials=("BK7", "air"),
+    ),
+    tlm.Gap(100),
+    tlm.ImagePlane(50),
+)
+
+tlm.simple_optimize(optics, tlm.optim.Adam(optics.parameters(), lr=5e-4), 100)
+
+tlm.show2d(optics, title="Landscape Lens")
+tlm.export_json(optics, "landscape.json", dim=2, title="Landscape Lens")
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0492a6bbc13a..5b2fe8ec4607 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20868,6 +20868,8 @@ self: super: with self; {
 
   torchio = callPackage ../development/python-modules/torchio { };
 
+  torchlensmaker = callPackage ../development/python-modules/torchlensmaker { };
+
   torchlibrosa = callPackage ../development/python-modules/torchlibrosa { };
 
   torchmd-net = callPackage ../development/python-modules/torchmd-net { };
