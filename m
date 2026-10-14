From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pywillow: init at 0.1.2
Date: Wed, 14 Oct 2026 03:44:03 +0000
Message-ID: <573869.patch.5139052778a3@nixpkgs.nixlore.dev>
In-Reply-To: <573869@nixpkgs.nixlore.dev>
References: <573869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573869/commits/5139052778a3161a27961da61bc2e742ec450798
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywillow/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywillow/default.nix

diff --git a/pkgs/development/python-modules/pywillow/default.nix b/pkgs/development/python-modules/pywillow/default.nix
new file mode 100644
index 000000000000..e56b4360f72c
--- /dev/null
+++ b/pkgs/development/python-modules/pywillow/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  hatchling,
+  aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pywillow";
+  version = "0.1.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "PlantWithWillow";
+    repo = "pywillow";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lulXzZH+73usepnsJm2qilfGjp5BGH3xdLDMkiEic6w=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pywillow" ];
+
+  meta = {
+    description = "Async Python client for the Willow plant sensor API";
+    homepage = "https://github.com/PlantWithWillow/pywillow";
+    changelog = "https://github.com/PlantWithWillow/pywillow/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..7a54d0d1d198 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17621,6 +17621,8 @@ self: super: with self; {
 
   pywilight = callPackage ../development/python-modules/pywilight { };
 
+  pywillow = callPackage ../development/python-modules/pywillow { };
+
   pywinbox = callPackage ../development/python-modules/pywinbox { };
 
   pywinctl = callPackage ../development/python-modules/pywinctl { };
