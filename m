From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.streamlit-echarts: init at 0.4.0
Date: Wed, 17 Dec 2025 09:23:29 +0000
Message-ID: <471603.patch.6575257972b1@nixpkgs.nixlore.dev>
In-Reply-To: <471603@nixpkgs.nixlore.dev>
References: <471603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471603/commits/6575257972b18584cfad14f83e70217fd935b477
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Streamlit component to render ECharts

https://github.com/andfanilo/streamlit-echarts
---
 .../streamlit-echarts/default.nix             | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-echarts/default.nix

diff --git a/pkgs/development/python-modules/streamlit-echarts/default.nix b/pkgs/development/python-modules/streamlit-echarts/default.nix
new file mode 100644
index 000000000000..b0032853b100
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-echarts/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyecharts,
+  setuptools,
+  streamlit,
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit-echarts";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andfanilo";
+    repo = "streamlit-echarts";
+    tag = "v${version}";
+    hash = "sha256-VNliCZPkAYUx+TacBc6PrS4C4bjM5fmVx/Sj6aSw2Yc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyecharts
+    streamlit
+  ];
+
+  pythonImportsCheck = [ "streamlit_echarts" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Streamlit component to render ECharts";
+    homepage = "https://github.com/andfanilo/streamlit-echarts";
+    changelog = "https://github.com/andfanilo/streamlit-echarts/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ce0749780a0..80fc70c67757 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18200,6 +18200,8 @@ self: super: with self; {
 
   streamlit-card = callPackage ../development/python-modules/streamlit-card { };
 
+  streamlit-echarts = callPackage ../development/python-modules/streamlit-echarts { };
+
   streamlit-folium = callPackage ../development/python-modules/streamlit-folium { };
 
   streamlit-kpi-card = callPackage ../development/python-modules/streamlit-kpi-card { };
