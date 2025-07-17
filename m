From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vegehub: init at 0.1.24
Date: Thu, 17 Jul 2025 01:26:16 +0000
Message-ID: <425966.patch.5f0f1d545981@nixpkgs.nixlore.dev>
In-Reply-To: <425966@nixpkgs.nixlore.dev>
References: <425966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425966/commits/5f0f1d5459817a350a41824a63ee7e7ef0f5e9ee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vegehub/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/vegehub/default.nix

diff --git a/pkgs/development/python-modules/vegehub/default.nix b/pkgs/development/python-modules/vegehub/default.nix
new file mode 100644
index 000000000000..ae7b272fb8bf
--- /dev/null
+++ b/pkgs/development/python-modules/vegehub/default.nix
@@ -0,0 +1,48 @@
+{
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "vegehub";
+  version = "0.1.24";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Thulrus";
+    repo = "VegeHubPyPiLib";
+    tag = "V${version}";
+    hash = "sha256-W/5kvertNC7w2IS/N5k06cDyNFgel2s4/znR+Lz5RJU=";
+  };
+
+  postPatch = ''
+    rm -r dist
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "vegehub" ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Basic package for simplifying interactions with the Vegetronix VegeHub";
+    homepage = "https://github.com/Thulrus/VegeHubPyPiLib";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bd972a556b9..99078727ade6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19171,6 +19171,8 @@ self: super: with self; {
 
   vega-datasets = callPackage ../development/python-modules/vega-datasets { };
 
+  vegehub = callPackage ../development/python-modules/vegehub { };
+
   vehicle = callPackage ../development/python-modules/vehicle { };
 
   velbus-aio = callPackage ../development/python-modules/velbus-aio { };
