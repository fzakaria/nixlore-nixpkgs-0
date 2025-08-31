From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.streamlit-jupyter: init at 0.3.1
Date: Sun, 31 Aug 2025 16:53:42 +0000
Message-ID: <438959.patch.d0db2bbb2237@nixpkgs.nixlore.dev>
In-Reply-To: <438959@nixpkgs.nixlore.dev>
References: <438959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438959/commits/d0db2bbb22370af5146d5ad7c30d6ee774c29656
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddobrinskiy.github.io/streamlit-jupyter/readme.html
---
 .../streamlit-jupyter/default.nix             | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-jupyter/default.nix

diff --git a/pkgs/development/python-modules/streamlit-jupyter/default.nix b/pkgs/development/python-modules/streamlit-jupyter/default.nix
new file mode 100644
index 000000000000..e146c3fbcb23
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-jupyter/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  fastcore,
+  ipywidgets,
+  jupyter,
+  stqdm,
+  streamlit,
+  tabulate,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit-jupyter";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ddobrinskiy";
+    repo = "streamlit-jupyter";
+    tag = "v${version}";
+    hash = "sha256-JVoLhb8h6fz/x315MzrccRjgmgIgnYR0hqTr5zdm2MA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fastcore
+    ipywidgets
+    jupyter
+    stqdm
+    streamlit
+    tabulate
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "streamlit_jupyter" ];
+
+  meta = {
+    homepage = "https://ddobrinskiy.github.io/streamlit-jupyter/readme.html";
+    description = "Preview and develop streamlit apps in jupyter notebooks";
+    maintainers = with lib.maintainers; [ Luflosi ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 923cc2d8fe24..d0b376342cbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17605,6 +17605,8 @@ self: super: with self; {
 
   streamlit = callPackage ../development/python-modules/streamlit { };
 
+  streamlit-jupyter = callPackage ../development/python-modules/streamlit-jupyter { };
+
   streamz = callPackage ../development/python-modules/streamz { };
 
   strenum = callPackage ../development/python-modules/strenum { };
