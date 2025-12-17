From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.streamlit-folium: init at 0.25.3
Date: Wed, 17 Dec 2025 00:50:12 +0000
Message-ID: <471508.patch.0b1e5eda043a@nixpkgs.nixlore.dev>
In-Reply-To: <471508@nixpkgs.nixlore.dev>
References: <471508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471508/commits/0b1e5eda043a012250ce5041702d1a64e246d94c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Streamlit Component for rendering Folium maps

https://github.com/randyzwitch/streamlit-folium
---
 .../streamlit-folium/default.nix              | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-folium/default.nix

diff --git a/pkgs/development/python-modules/streamlit-folium/default.nix b/pkgs/development/python-modules/streamlit-folium/default.nix
new file mode 100644
index 000000000000..8500ba9beedd
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-folium/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  branca,
+  buildPythonPackage,
+  fetchFromGitHub,
+  folium,
+  jinja2,
+  pytest-playwright,
+  pytest-rerunfailures,
+  pytestCheckHook,
+  streamlit,
+  uv-build,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit-folium";
+  version = "0.25.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "randyzwitch";
+    repo = "streamlit-folium";
+    tag = "v${version}";
+    hash = "sha256-ACllvlT2zPyV7IS00LVgnf2u5jMChVJlDgNlWk0c9fo=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.4,<0.9" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    branca
+    folium
+    jinja2
+    streamlit
+  ];
+
+  nativeCheckInputs = [
+    pytest-playwright
+    pytest-rerunfailures
+    pytestCheckHook
+    streamlit
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "streamlit_folium" ];
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  disabledTestPaths = [
+    # Don't run tests that require chromium
+    "tests/test_frontend.py"
+  ];
+
+  meta = {
+    description = "Streamlit Component for rendering Folium maps";
+    homepage = "https://github.com/randyzwitch/streamlit-folium";
+    changelog = "https://github.com/randyzwitch/streamlit-folium/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45281040bfd8..498152bf1dd9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18138,6 +18138,8 @@ self: super: with self; {
 
   streamlit = callPackage ../development/python-modules/streamlit { };
 
+  streamlit-folium = callPackage ../development/python-modules/streamlit-folium { };
+
   streamz = callPackage ../development/python-modules/streamz { };
 
   strenum = callPackage ../development/python-modules/strenum { };
