From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rendercanvas: init at 2.2.1
Date: Sat, 04 Oct 2025 20:34:28 +0000
Message-ID: <448620.patch.372b1b3f23c9@nixpkgs.nixlore.dev>
In-Reply-To: <448620@nixpkgs.nixlore.dev>
References: <448620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448620/commits/372b1b3f23c9c522c22a7d890982c7d1020f945e
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rendercanvas/default.nix   | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/rendercanvas/default.nix

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
new file mode 100644
index 000000000000..336bac33a7d8
--- /dev/null
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  flit-core,
+
+  # dependencies
+  sniffio,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+  imageio,
+  glfw,
+  numpy,
+  trio,
+  wgpu-py,
+
+  nix-update-script,
+}:
+buildPythonPackage rec {
+  pname = "rendercanvas";
+  version = "2.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pygfx";
+    repo = "rendercanvas";
+    tag = "v${version}";
+    hash = "sha256-6vvPIu+Zi+9ndcWHP43X0Qd+XCO7+tr8XCFm+bwCazE=";
+  };
+
+  postPatch = ''
+    rm -r rendercanvas/__pyinstaller
+  '';
+
+  build-system = [ flit-core ];
+
+  dependencies = [ sniffio ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    glfw
+    imageio
+    numpy
+    trio
+    # break circular dependency cycle
+    (wgpu-py.overrideAttrs { doInstallCheck = false; })
+  ];
+
+  # flaky timing and / or interrupt based tests
+  disabledTests = [ "test_offscreen_event_loop" ];
+  disabledTestPaths = [
+    "tests/test_loop.py"
+    "tests/test_scheduling.py"
+  ];
+
+  pythonImportsCheck = [ "rendercanvas" ];
+
+  meta = {
+    description = "One canvas API, multiple backends";
+    homepage = "https://github.com/pygfx/rendercanvas";
+    changelog = "https://github.com/pygfx/rendercanvas/releases/tag/${src.tag}";
+
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.bengsparks ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e3aefcf48cf..32d6293de63a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15841,6 +15841,8 @@ self: super: with self; {
 
   rencode = callPackage ../development/python-modules/rencode { };
 
+  rendercanvas = callPackage ../development/python-modules/rendercanvas { };
+
   rendercv-fonts = callPackage ../development/python-modules/rendercv-fonts { };
 
   reno = callPackage ../development/python-modules/reno { };
