From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysmartyplants: init at 0.2.1
Date: Mon, 23 Nov 2026 21:35:42 +0000
Message-ID: <592276.patch.d0e178132da0@nixpkgs.nixlore.dev>
In-Reply-To: <592276@nixpkgs.nixlore.dev>
References: <592276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592276/commits/d0e178132da0081a9a04fddd7571b71bad45b742
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmartyplants/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysmartyplants/default.nix

diff --git a/pkgs/development/python-modules/pysmartyplants/default.nix b/pkgs/development/python-modules/pysmartyplants/default.nix
new file mode 100644
index 000000000000..3b621227a28f
--- /dev/null
+++ b/pkgs/development/python-modules/pysmartyplants/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytest-aiohttp,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pysmartyplants";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "smartyplantstech";
+    repo = "pysmartyplants";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bnM2SFU4GYJsDrSwQlz5nXzoznLAWcp+d0G9ruuLBlE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pysmartyplants" ];
+
+  meta = {
+    description = "Async client for the SmartyPlants integration API";
+    homepage = "https://github.com/smartyplantstech/pysmartyplants";
+    changelog = "https://github.com/smartyplantstech/pysmartyplants/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..95898028fe5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16580,6 +16580,8 @@ self: super: with self; {
 
   pysmarty2 = callPackage ../development/python-modules/pysmarty2 { };
 
+  pysmartyplants = callPackage ../development/python-modules/pysmartyplants { };
+
   pysmb = callPackage ../development/python-modules/pysmb { };
 
   pysmbc = callPackage ../development/python-modules/pysmbc { };
