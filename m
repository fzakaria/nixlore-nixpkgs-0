From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyscorpiontrack: init at 0.1.2
Date: Fri, 07 Aug 2026 17:07:11 +0000
Message-ID: <550242.patch.1d3fac3e09e0@nixpkgs.nixlore.dev>
In-Reply-To: <550242@nixpkgs.nixlore.dev>
References: <550242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550242/commits/1d3fac3e09e0823b931e98c05c92374ca087e90a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyscorpiontrack/default.nix               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyscorpiontrack/default.nix

diff --git a/pkgs/development/python-modules/pyscorpiontrack/default.nix b/pkgs/development/python-modules/pyscorpiontrack/default.nix
new file mode 100644
index 000000000000..710626b2c6c9
--- /dev/null
+++ b/pkgs/development/python-modules/pyscorpiontrack/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyscorpiontrack";
+  version = "0.1.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "Herbertmt978";
+    repo = "python-scorpiontrack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pv0k8Lw/OW1dxKw7NECCUr6aNqMhBguQhn9GHiQJEc4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyscorpiontrack" ];
+
+  meta = {
+    description = "Async Python client for ScorpionTrack shared-location links";
+    homepage = "https://github.com/Herbertmt978/python-scorpiontrack";
+    changelog = "https://github.com/Herbertmt978/python-scorpiontrack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4027f18d3c17..a4428ac5a8a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15807,6 +15807,8 @@ self: super: with self; {
 
   pyschlage = callPackage ../development/python-modules/pyschlage { };
 
+  pyscorpiontrack = callPackage ../development/python-modules/pyscorpiontrack { };
+
   pyscreenshot = callPackage ../development/python-modules/pyscreenshot { };
 
   pyscreeze = callPackage ../development/python-modules/pyscreeze { };
