From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coco-experiment: init at 2.8.3
Date: Sat, 24 Oct 2026 10:05:14 +0000
Message-ID: <578248.patch.aaa6acd118b2@nixpkgs.nixlore.dev>
In-Reply-To: <578248@nixpkgs.nixlore.dev>
References: <578248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578248/commits/aaa6acd118b2142391d628efd24f4f5007e3bd90
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../coco-experiment/default.nix               | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/coco-experiment/default.nix

diff --git a/pkgs/development/python-modules/coco-experiment/default.nix b/pkgs/development/python-modules/coco-experiment/default.nix
new file mode 100644
index 000000000000..f44722bf3a7b
--- /dev/null
+++ b/pkgs/development/python-modules/coco-experiment/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # build-system
+  cython,
+  meson-python,
+  numpy,
+
+  # nativeBuildInputs
+  colorama,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "coco-experiment";
+  version = "2.8.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "numbbo";
+    repo = "coco-experiment";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QnoGWvWPVuZvxbCer0LNd8XPJ672flhp3DjxwSTyjPw=";
+  };
+
+  postPatch =
+    # The version is normally obtained from `git describe`
+    ''
+      substituteInPlace scripts/fabricate \
+        --replace-fail 'COCO_VERSION = git_version()' 'COCO_VERSION = "${finalAttrs.version}"' \
+        --replace-fail 'COCO_RUST_VERSION = git_version(format="rust")' 'COCO_RUST_VERSION = "${finalAttrs.version}"'
+    ''
+    # Relax over-tight build-system pins
+    + ''
+      substituteInPlace build/python/pyproject.toml \
+        --replace-fail '"meson-python >= 0.22"' '"meson-python"' \
+        --replace-fail '"wheel", ' ""
+    '';
+
+  # Amalgamate the C sources and generate _version.py into build/python
+  preBuild = ''
+    python scripts/fabricate \
+      --skip-c \
+      --skip-java \
+      --skip-matlab \
+      --skip-octave \
+      --skip-rust \
+      --skip-unit-tests \
+      --skip-integration-tests
+    cd build/python
+  '';
+
+  build-system = [
+    cython
+    meson-python
+    numpy
+  ];
+
+  nativeBuildInputs = [
+    # meson runs `python src/cocoex/_version.py` to get the version
+    python
+    colorama
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "cocoex" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # `example/` requires cocopp, scipy and runs full benchmark experiments
+  enabledTestPaths = [ "tests" ];
+
+  meta = {
+    description = "Benchmarking framework for all types of black-box optimization algorithms";
+    homepage = "https://github.com/numbbo/coco-experiment";
+    changelog = "https://github.com/numbbo/coco-experiment/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..e8018fe50dc1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3387,6 +3387,8 @@ self: super: with self; {
 
   cock = callPackage ../development/python-modules/cock { };
 
+  coco-experiment = callPackage ../development/python-modules/coco-experiment { };
+
   coconut = callPackage ../development/python-modules/coconut { };
 
   cocotb = callPackage ../development/python-modules/cocotb { };
