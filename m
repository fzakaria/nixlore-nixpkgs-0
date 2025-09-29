From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.irm-kmi-api: init at 1.1.0
Date: Mon, 29 Sep 2025 17:25:18 +0000
Message-ID: <447243.patch.1c882889c45c@nixpkgs.nixlore.dev>
In-Reply-To: <447243@nixpkgs.nixlore.dev>
References: <447243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447243/commits/1c882889c45ce473888b36a94f8ef0f35d2891fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/irm-kmi-api/default.nix    | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/irm-kmi-api/default.nix

diff --git a/pkgs/development/python-modules/irm-kmi-api/default.nix b/pkgs/development/python-modules/irm-kmi-api/default.nix
new file mode 100644
index 000000000000..91e32ab59695
--- /dev/null
+++ b/pkgs/development/python-modules/irm-kmi-api/default.nix
@@ -0,0 +1,47 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  svgwrite,
+}:
+
+buildPythonPackage rec {
+  pname = "irm-kmi-api";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jdejaegh";
+    repo = "irm-kmi-api";
+    tag = version;
+    hash = "sha256-E8lf2TpeA91mRbxXYCsuum0mJdE5XLXX0l8CKEl5SFw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    svgwrite
+  ];
+
+  pythonImportsCheck = [ "irm_kmi_api" ];
+
+  nativeCheckInputs = [
+    freezegun
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/jdejaegh/irm-kmi-api/releases/tag/${src.tag}";
+    description = "Retrieve data from the Belgian Royal Meteorological Institute";
+    homepage = "https://github.com/jdejaegh/irm-kmi-api";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb45c286334a..4fae7f7a77aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7261,6 +7261,8 @@ self: super: with self; {
 
   irisclient = callPackage ../development/python-modules/irisclient { };
 
+  irm-kmi-api = callPackage ../development/python-modules/irm-kmi-api { };
+
   isal = callPackage ../development/python-modules/isal { };
 
   isbnlib = callPackage ../development/python-modules/isbnlib { };
