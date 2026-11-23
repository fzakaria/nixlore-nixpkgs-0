From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiofarmad: init at 0.6.7
Date: Mon, 23 Nov 2026 05:24:48 +0000
Message-ID: <591973.patch.f05244d51dc8@nixpkgs.nixlore.dev>
In-Reply-To: <591973@nixpkgs.nixlore.dev>
References: <591973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591973/commits/f05244d51dc89155144a1092a636434f8667258f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiofarmad/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiofarmad/default.nix

diff --git a/pkgs/development/python-modules/aiofarmad/default.nix b/pkgs/development/python-modules/aiofarmad/default.nix
new file mode 100644
index 000000000000..607b02491ddc
--- /dev/null
+++ b/pkgs/development/python-modules/aiofarmad/default.nix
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
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiofarmad";
+  version = "0.6.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "DaanVervacke";
+    repo = "aiofarmad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JH8m5nBenUiFQXEraYk42Zy1TCYkp5MKj4pfby9Z++Y=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiofarmad" ];
+
+  meta = {
+    description = "Unofficial asynchronous Python library to interact with the Mijn Farmad Apotheek API";
+    homepage = "https://github.com/DaanVervacke/aiofarmad";
+    changelog = "https://github.com/DaanVervacke/aiofarmad/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..99e690467b19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -312,6 +312,8 @@ self: super: with self; {
 
   aioextensions = callPackage ../development/python-modules/aioextensions { };
 
+  aiofarmad = callPackage ../development/python-modules/aiofarmad { };
+
   aiofile = callPackage ../development/python-modules/aiofile { };
 
   aiofiles = callPackage ../development/python-modules/aiofiles { };
