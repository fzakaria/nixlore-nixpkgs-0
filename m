From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.defeatbeta-api: init at 0.0.63
Date: Wed, 04 Nov 2026 00:03:41 +0000
Message-ID: <582902.patch.3cecb3db2448@nixpkgs.nixlore.dev>
In-Reply-To: <582902@nixpkgs.nixlore.dev>
References: <582902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582902/commits/3cecb3db2448b8605cc1a19d2b6957be2144aeea
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../python-modules/defeatbeta-api/default.nix | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/defeatbeta-api/default.nix

diff --git a/pkgs/development/python-modules/defeatbeta-api/default.nix b/pkgs/development/python-modules/defeatbeta-api/default.nix
new file mode 100644
index 000000000000..9e6e2851447b
--- /dev/null
+++ b/pkgs/development/python-modules/defeatbeta-api/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  duckdb,
+  fetchFromGitHub,
+  fsspec,
+  h2,
+  httpx,
+  ipython,
+  matplotlib,
+  numpy,
+  openai,
+  openpyxl,
+  pandas,
+  psutil,
+  pyfiglet,
+  pysbd,
+  pysocks,
+  requests,
+  rich,
+  setuptools,
+  socksio,
+  tabulate,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "defeatbeta-api";
+  version = "0.0.63";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "defeat-beta";
+    repo = "defeatbeta-api";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-/I0q1+ndHtAjrr3LfUgUG3fPnJC0NsVmdFhN1nfxCRk=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "duckdb"
+    "ipython"
+  ];
+
+  dependencies = [
+    duckdb
+    fsspec
+    h2
+    httpx
+    ipython
+    matplotlib
+    numpy
+    openai
+    openpyxl
+    pandas
+    psutil
+    pyfiglet
+    pysbd
+    pysocks
+    requests
+    rich
+    socksio
+    tabulate
+    urllib3
+  ];
+
+  # The test suite queries the upstream market data service.
+  doCheck = false;
+
+  pythonImportsCheck = [ "defeatbeta_api" ];
+
+  meta = {
+    description = "Open source alternative to Yahoo Finance's market data APIs";
+    homepage = "https://github.com/defeat-beta/defeatbeta-api";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa03991a627b..21607418ca21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4326,6 +4326,8 @@ self: super: with self; {
 
   defcon = callPackage ../development/python-modules/defcon { };
 
+  defeatbeta-api = callPackage ../development/python-modules/defeatbeta-api { };
+
   deform = callPackage ../development/python-modules/deform { };
 
   defusedcsv = callPackage ../development/python-modules/defusedcsv { };
