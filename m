From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.streamlit-kpi-card: init at 0.1.2
Date: Wed, 17 Dec 2025 17:24:00 +0000
Message-ID: <471722.patch.6614dee5c942@nixpkgs.nixlore.dev>
In-Reply-To: <471722@nixpkgs.nixlore.dev>
References: <471722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471722/commits/6614dee5c942d67e9547a9d561f1ecd997b8abaf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KPI cards for Streamlit

https://github.com/pjoachims/streamlit-kpi-card
---
 .../streamlit-kpi-card/default.nix            | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-kpi-card/default.nix

diff --git a/pkgs/development/python-modules/streamlit-kpi-card/default.nix b/pkgs/development/python-modules/streamlit-kpi-card/default.nix
new file mode 100644
index 000000000000..b4ba449c0a34
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-kpi-card/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pandas,
+  streamlit,
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit-kpi-card";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pjoachims";
+    repo = "streamlit-kpi-card";
+    tag = version;
+    hash = "sha256-w2hUEad6sMFq/KbYnNX7E/vOkIqsLwJZmzdgQTSVMm4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=45,<70" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pandas
+    streamlit
+  ];
+
+  pythonImportsCheck = [ "streamlit_kpi_card" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "KPI cards for Streamlit";
+    homepage = "https://github.com/pjoachims/streamlit-kpi-card";
+    changelog = "https://github.com/pjoachims/streamlit-kpi-card/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22f8feba5c7c..18fa75fc839e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18182,6 +18182,8 @@ self: super: with self; {
 
   streamlit-folium = callPackage ../development/python-modules/streamlit-folium { };
 
+  streamlit-kpi-card = callPackage ../development/python-modules/streamlit-kpi-card { };
+
   streamlit-notify = callPackage ../development/python-modules/streamlit-notify { };
 
   streamz = callPackage ../development/python-modules/streamz { };
