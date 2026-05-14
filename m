From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:28 +0000
Message-ID: <520196.patch.25166a329329@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/25166a3293295819bafe47554b81799e1e34e07b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rosbag-resurrector/default.nix            | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosbag-resurrector/default.nix

diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
new file mode 100644
index 000000000000..aa0c67f42491
--- /dev/null
+++ b/pkgs/development/python-modules/rosbag-resurrector/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
+  duckdb,
+  h5py,
+  fastapi,
+  numpy,
+  mcap,
+  mcap-ros2-support,
+  pandas,
+  plotly,
+  polars,
+  pyarrow,
+  rich,
+  typer,
+  uvicorn,
+  # tests
+  httpx,
+  pillow,
+  psutil,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rosbag-resurrector";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vikramnagashoka";
+    repo = "rosbag-resurrector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r1GwP9ObqtOTkQ41h4+GbiNgTfepvKhGywRv8/wPgk4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    duckdb
+    h5py
+    fastapi
+    numpy
+    mcap
+    mcap-ros2-support
+    pandas
+    plotly
+    polars
+    pyarrow
+    rich
+    typer
+    uvicorn
+  ];
+
+  nativeCheckInputs = [
+    httpx
+    pillow
+    psutil
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "resurrector" ];
+
+  meta = {
+    changelog = "https://github.com/vikramnagashoka/rosbag-resurrector/releases/tag/${finalAttrs.src.tag}";
+    description = "Pandas-like analysis for robotics bag files with health checks, sync, ML export, semantic search, and WebSocket bridge.";
+    homepage = "https://github.com/vikramnagashoka/rosbag-resurrector/";
+    downloadPage = "https://github.com/vikramnagashoka/rosbag-resurrector/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfb8020fb807..71fc92f9f0e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18788,6 +18788,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosbag-resurrector = callPackage ../development/python-modules/rosbag-resurrector { };
+
   rosbags = callPackage ../development/python-modules/rosbags { };
 
   rospkg = callPackage ../development/python-modules/rospkg { };
