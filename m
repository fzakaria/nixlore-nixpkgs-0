From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiothreema: init at 0.2.0
Date: Wed, 14 Oct 2026 03:23:53 +0000
Message-ID: <573864.patch.d49eb1842b37@nixpkgs.nixlore.dev>
In-Reply-To: <573864@nixpkgs.nixlore.dev>
References: <573864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573864/commits/d49eb1842b37d11bf69c8ed49cbf0f7eff91bb4d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiothreema/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiothreema/default.nix

diff --git a/pkgs/development/python-modules/aiothreema/default.nix b/pkgs/development/python-modules/aiothreema/default.nix
new file mode 100644
index 000000000000..5754a42b8562
--- /dev/null
+++ b/pkgs/development/python-modules/aiothreema/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pynacl,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiothreema";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LukasQ";
+    repo = "aiothreema";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JMnw6zQlMXbtCHrCo2CRBZPS7iSCYsguAvWj5dNDrrw=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    pynacl
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiothreema" ];
+
+  meta = {
+    description = "Async Python client for the Threema Gateway HTTP API";
+    homepage = "https://github.com/LukasQ/aiothreema";
+    changelog = "https://github.com/LukasQ/aiothreema/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..4c139e2d7e04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -594,6 +594,8 @@ self: super: with self; {
 
   aiothreads = callPackage ../development/python-modules/aiothreads { };
 
+  aiothreema = callPackage ../development/python-modules/aiothreema { };
+
   aiotools = callPackage ../development/python-modules/aiotools { };
 
   aiotractive = callPackage ../development/python-modules/aiotractive { };
