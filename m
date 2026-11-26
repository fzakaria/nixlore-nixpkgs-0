From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotrimlight: init at 0.4.0
Date: Thu, 26 Nov 2026 18:55:06 +0000
Message-ID: <593768.patch.1018c50a919d@nixpkgs.nixlore.dev>
In-Reply-To: <593768@nixpkgs.nixlore.dev>
References: <593768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593768/commits/1018c50a919d26c638208c0cc819f9e310460460
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiotrimlight/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiotrimlight/default.nix

diff --git a/pkgs/development/python-modules/aiotrimlight/default.nix b/pkgs/development/python-modules/aiotrimlight/default.nix
new file mode 100644
index 000000000000..c5b53ba941ac
--- /dev/null
+++ b/pkgs/development/python-modules/aiotrimlight/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiotrimlight";
+  version = "0.4.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "spdevpro";
+    repo = "trimlight-ha-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zFQVZvFYkFOcvKweeETNa3/Iu0RLcqrDNq5d2GDoips=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "aiotrimlight" ];
+
+  meta = {
+    description = "Asynchronous client for the Trimlight V3 local HTTP API";
+    homepage = "https://github.com/spdevpro/trimlight-ha-api";
+    changelog = "https://github.com/spdevpro/trimlight-ha-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..c231dfe85ec9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -618,6 +618,8 @@ self: super: with self; {
 
   aiotractive = callPackage ../development/python-modules/aiotractive { };
 
+  aiotrimlight = callPackage ../development/python-modules/aiotrimlight { };
+
   aiounifi = callPackage ../development/python-modules/aiounifi { };
 
   aiounittest = callPackage ../development/python-modules/aiounittest { };
