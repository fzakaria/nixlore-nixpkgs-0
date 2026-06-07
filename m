From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ouman-eh-800-api: init at 0.5.0
Date: Sun, 07 Jun 2026 05:09:05 +0000
Message-ID: <529022.patch.c66ff8b8751a@nixpkgs.nixlore.dev>
In-Reply-To: <529022@nixpkgs.nixlore.dev>
References: <529022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529022/commits/c66ff8b8751a3384155781b1d9d72b7a3cd84ef3
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ouman-eh-800-api/default.nix              | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/ouman-eh-800-api/default.nix

diff --git a/pkgs/development/python-modules/ouman-eh-800-api/default.nix b/pkgs/development/python-modules/ouman-eh-800-api/default.nix
new file mode 100644
index 000000000000..e84d768dce1a
--- /dev/null
+++ b/pkgs/development/python-modules/ouman-eh-800-api/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ouman-eh-800-api";
+  version = "0.5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "Markus98";
+    repo = "ouman-eh-800-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1CEn44Uw+OH4DXcATt6qvsi3Ce4ghorWyS7lBhO2lH4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.21,<0.10.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "ouman_eh_800_api" ];
+
+  meta = {
+    description = "Async client for communicating with the Ouman EH-800 heating controller";
+    homepage = "https://github.com/Markus98/ouman-eh-800-api";
+    changelog = "https://github.com/Markus98/ouman-eh-800-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89ca0b58fe5f..0a3c2090001a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12171,6 +12171,8 @@ self: super: with self; {
 
   otxv2 = callPackage ../development/python-modules/otxv2 { };
 
+  ouman-eh-800-api = callPackage ../development/python-modules/ouman-eh-800-api { };
+
   ourgroceries = callPackage ../development/python-modules/ourgroceries { };
 
   outcome = callPackage ../development/python-modules/outcome { };
