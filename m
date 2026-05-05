From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xacrodoc: init at 2.0.1
Date: Tue, 05 May 2026 20:26:40 +0000
Message-ID: <517018.patch.a5d2178c460e@nixpkgs.nixlore.dev>
In-Reply-To: <517018@nixpkgs.nixlore.dev>
References: <517018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517018/commits/a5d2178c460e634ba4ce1f3f10805a2d628838d8
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xacrodoc/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/xa/xacrodoc/package.nix

diff --git a/pkgs/by-name/xa/xacrodoc/package.nix b/pkgs/by-name/xa/xacrodoc/package.nix
new file mode 100644
index 000000000000..c4b8491e599e
--- /dev/null
+++ b/pkgs/by-name/xa/xacrodoc/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+
+  python3Packages,
+  xacro,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "xacrodoc";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamheins";
+    repo = "xacrodoc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zuyd+lVcrz06yEgapoTjOZP+mxfOsk52rQE33aKV0qI=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = [
+    python3Packages.rospkg
+    xacro
+  ];
+
+  optional-dependencies = {
+    mujoco = [
+      python3Packages.mujoco
+    ];
+  };
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "xacrodoc"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Compile xacro files to plain URDF or MJCF from Python or the command line (no ROS required)";
+    homepage = "https://github.com/adamheins/xacrodoc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "xacrodoc";
+  };
+})
