From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.celerite: init at 0.4.3
Date: Sat, 24 Oct 2026 10:02:05 +0000
Message-ID: <578242.patch.f5de7463980b@nixpkgs.nixlore.dev>
In-Reply-To: <578242@nixpkgs.nixlore.dev>
References: <578242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578242/commits/f5de7463980b43dc7afcc1a9298dab7df0e4a9a0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/celerite/default.nix       | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/celerite/default.nix

diff --git a/pkgs/development/python-modules/celerite/default.nix b/pkgs/development/python-modules/celerite/default.nix
new file mode 100644
index 000000000000..18068e33a1d8
--- /dev/null
+++ b/pkgs/development/python-modules/celerite/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  numpy,
+  pybind11,
+  setuptools,
+  setuptools-scm,
+
+  # buildInputs
+  eigen,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "celerite";
+  version = "0.4.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dfm";
+    repo = "celerite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mvItSBAnR/NHgakZMkrL6GblA1UyX4jRC+l8Hh8PXHE=";
+  };
+
+  # Use nixpkgs' eigen instead of the git submodule
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"cpp/lib/eigen"' '"${eigen}/include/eigen3"'
+  '';
+
+  build-system = [
+    numpy
+    pybind11
+    setuptools
+    setuptools-scm
+  ];
+
+  buildInputs = [ eigen ];
+
+  dependencies = [ numpy ];
+
+  pythonImportsCheck = [ "celerite" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Prevent the source directory from shadowing the installed package (with its compiled extension)
+  preCheck = ''
+    rm -rf celerite
+  '';
+
+  meta = {
+    description = "Scalable 1D Gaussian Processes";
+    homepage = "https://github.com/dfm/celerite";
+    changelog = "https://github.com/dfm/celerite/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..e1a1f7f0d866 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2998,6 +2998,8 @@ self: super: with self; {
 
   cel-python = callPackage ../development/python-modules/cel-python { };
 
+  celerite = callPackage ../development/python-modules/celerite { };
+
   celery = callPackage ../development/python-modules/celery { };
 
   celery-batches = callPackage ../development/python-modules/celery-batches { };
