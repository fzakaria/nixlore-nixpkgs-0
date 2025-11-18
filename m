From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ekey-bionyxpy: init at 1.0.0
Date: Tue, 18 Nov 2025 05:04:03 +0000
Message-ID: <462778.patch.5d3dca8f2eb2@nixpkgs.nixlore.dev>
In-Reply-To: <462778@nixpkgs.nixlore.dev>
References: <462778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462778/commits/5d3dca8f2eb235617820e2d4588c287a64453b59
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ekey-bionyxpy/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/ekey-bionyxpy/default.nix

diff --git a/pkgs/development/python-modules/ekey-bionyxpy/default.nix b/pkgs/development/python-modules/ekey-bionyxpy/default.nix
new file mode 100644
index 000000000000..48121fe29099
--- /dev/null
+++ b/pkgs/development/python-modules/ekey-bionyxpy/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ekey-bionyxpy";
+  version = "1.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "richardpolzer";
+    repo = "ekey-bionyx-api";
+    tag = version;
+    hash = "sha256-wKgIQp+E1fzOrp2Xx14RXvtxQMOb0rFkI55q2Rw+JNg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "ekey_bionyxpy" ];
+
+  meta = {
+    description = "Interact with the bionyx third party API of the ekey biometric systems";
+    homepage = "https://github.com/richardpolzer/ekey-bionyx-api";
+    changelog = "https://github.com/richardpolzer/ekey-bionyx-api/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79d3dc79a613..7e3cdc61bddc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4733,6 +4733,8 @@ self: super: with self; {
 
   eiswarnung = callPackage ../development/python-modules/eiswarnung { };
 
+  ekey-bionyxpy = callPackage ../development/python-modules/ekey-bionyxpy { };
+
   elastic-apm = callPackage ../development/python-modules/elastic-apm { };
 
   elastic-transport = callPackage ../development/python-modules/elastic-transport { };
