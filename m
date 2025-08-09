From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.moehlenhoff-alpha2: init at 1.4.0
Date: Sat, 09 Aug 2025 16:39:30 +0000
Message-ID: <432302.patch.4740c096e817@nixpkgs.nixlore.dev>
In-Reply-To: <432302@nixpkgs.nixlore.dev>
References: <432302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432302/commits/4740c096e8172478db36f8bfb95ec0f819de4db0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../moehlenhoff-alpha2/default.nix            | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/moehlenhoff-alpha2/default.nix

diff --git a/pkgs/development/python-modules/moehlenhoff-alpha2/default.nix b/pkgs/development/python-modules/moehlenhoff-alpha2/default.nix
new file mode 100644
index 000000000000..5fca6510acb4
--- /dev/null
+++ b/pkgs/development/python-modules/moehlenhoff-alpha2/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  xmltodict,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "moehlenhoff-alpha2";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "j-a-n";
+    repo = "python-moehlenhoff-alpha2";
+    tag = version;
+    hash = "sha256-bvT7kWFPIEQUgUxLGydd2e7SBA7vPV+YAzDqYLE7X+o=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    xmltodict
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    "moehlenhoff_alpha2"
+  ];
+
+  meta = {
+    description = "Python client for the Moehlenhoff Alpha2 underfloor heating system";
+    homepage = "https://github.com/j-a-n/python-moehlenhoff-alpha2";
+    changelog = "https://github.com/j-a-n/python-moehlenhoff-alpha2/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4870605e1404..828bb64eb289 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9441,6 +9441,8 @@ self: super: with self; {
 
   moderngl-window = callPackage ../development/python-modules/moderngl-window { };
 
+  moehlenhoff-alpha2 = callPackage ../development/python-modules/moehlenhoff-alpha2 { };
+
   mohawk = callPackage ../development/python-modules/mohawk { };
 
   molbar = callPackage ../development/python-modules/molbar { };
