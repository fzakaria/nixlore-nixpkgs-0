From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioproxmox: init at 0.1.5
Date: Thu, 26 Nov 2026 18:49:17 +0000
Message-ID: <593763.patch.85f5260e1380@nixpkgs.nixlore.dev>
In-Reply-To: <593763@nixpkgs.nixlore.dev>
References: <593763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593763/commits/85f5260e13802e2e13422f477c0e1413421e7fff
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioproxmox/default.nix     | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioproxmox/default.nix

diff --git a/pkgs/development/python-modules/aioproxmox/default.nix b/pkgs/development/python-modules/aioproxmox/default.nix
new file mode 100644
index 000000000000..f9a16050eb8c
--- /dev/null
+++ b/pkgs/development/python-modules/aioproxmox/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mashumaro,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioproxmox";
+  version = "0.1.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "compatech";
+    repo = "aioproxmox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6ZfYZobh2CspIqzaJ5bmkFlONnavukeAs6SNzFzihl4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools~=80.0" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aioproxmox" ];
+
+  meta = {
+    description = "Asynchronous Python library for Proxmox products";
+    homepage = "https://github.com/compatech/aioproxmox";
+    changelog = "https://github.com/compatech/aioproxmox/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..dd054c85dc6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -504,6 +504,8 @@ self: super: with self; {
 
   aioprometheus = callPackage ../development/python-modules/aioprometheus { };
 
+  aioproxmox = callPackage ../development/python-modules/aioproxmox { };
+
   aioptdevices = callPackage ../development/python-modules/aioptdevices { };
 
   aiopulse = callPackage ../development/python-modules/aiopulse { };
