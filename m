From: "Rana Umar Nadeem" <ranaumarnadeem632@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentestability: init at 0.0.1
Date: Fri, 10 Jul 2026 08:40:18 +0000
Message-ID: <540249.patch.49f6fce3b41e@nixpkgs.nixlore.dev>
In-Reply-To: <540249@nixpkgs.nixlore.dev>
References: <540249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540249/commits/49f6fce3b41ee3e1431bcc02a7fd4f013a026191
X-GitHub-Login: ranaumarnadeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentestability/package.nix | 67 +++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/op/opentestability/package.nix

diff --git a/pkgs/by-name/op/opentestability/package.nix b/pkgs/by-name/op/opentestability/package.nix
new file mode 100644
index 000000000000..72a633224264
--- /dev/null
+++ b/pkgs/by-name/op/opentestability/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "opentestability";
+  version = "0.0.1";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ranaumarnadeem";
+    repo = "OpenTestability";
+    tag = "v${version}";
+    hash = "sha256-ehfH5kaRhMh73vsSKEUqMa5RwW+DMhkPcxIwg0sYFTI=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+    cython
+    numpy
+  ];
+
+  dependencies = with python3Packages; [
+    numpy
+    networkx
+    matplotlib
+    pyyaml
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "opentestability"
+    "opentestability.core.scoap._kernels"
+  ];
+
+  # tests/conftest.py prepends the uncompiled src/ onto sys.path, which would
+  # shadow the installed compiled package; neutralise it so the checks run
+  # against the real installed artifact.
+  preCheck = ''
+    substituteInPlace tests/conftest.py \
+      --replace-fail 'sys.path.insert(0, str(PROJECT_ROOT / "src"))' 'pass'
+  '';
+
+  # unit exercises the compiled SCOAP kernel; integration exercises the bundled
+  # s27 netlist. System tests are skipped -- they write to a project-relative
+  # output dir. The "not slow" marker is applied via the project's
+  # tests/pytest.ini, discovered from these paths.
+  pytestFlagsArray = [
+    "tests/unit"
+    "tests/integration"
+  ];
+
+  meta = {
+    description = "SCOAP/COP testability analysis and test-point insertion for gate-level netlists";
+    homepage = "https://github.com/ranaumarnadeem/OpenTestability";
+    changelog = "https://github.com/ranaumarnadeem/OpenTestability/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "opentest";
+    maintainers = [ ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
