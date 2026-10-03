From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rosdoc2: init at 0.2.1
Date: Sat, 03 Oct 2026 08:05:59 +0000
Message-ID: <569704.patch.f4f196be3cc8@nixpkgs.nixlore.dev>
In-Reply-To: <569704@nixpkgs.nixlore.dev>
References: <569704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569704/commits/f4f196be3cc865005a84c14c521113a072fba0d2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosdoc2/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosdoc2/package.nix

diff --git a/pkgs/by-name/ro/rosdoc2/package.nix b/pkgs/by-name/ro/rosdoc2/package.nix
new file mode 100644
index 000000000000..8eefa96b95de
--- /dev/null
+++ b/pkgs/by-name/ro/rosdoc2/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rosdoc2";
+  version = "0.2.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-infrastructure";
+    repo = "rosdoc2";
+    tag = finalAttrs.version;
+    hash = "sha256-+D2R7RodN3zMimTa+EIlmL8KIM1LNIKn2hxzwcDaPuo=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = [
+    python3Packages.breathe
+    python3Packages.catkin-pkg
+    python3Packages.exhale
+    python3Packages.jinja2
+    python3Packages.osrf-pycommon
+    python3Packages.pyyaml
+    python3Packages.setuptools # Yes, this is required at runtime
+    python3Packages.sphinx
+    python3Packages.sphinx-rtd-theme
+    python3Packages.myst-parser
+  ];
+
+  pythonImportsCheck = [
+    "rosdoc2"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for generating documentation for ROS 2 packages";
+    homepage = "https://github.com/ros-infrastructure/rosdoc2";
+    changelog = "https://github.com/ros-infrastructure/rosdoc2/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "rosdoc2";
+  };
+})
