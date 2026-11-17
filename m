From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.haveniaq: init at 0.1.0
Date: Tue, 17 Nov 2026 17:09:00 +0000
Message-ID: <589584.patch.ee0f7f381cff@nixpkgs.nixlore.dev>
In-Reply-To: <589584@nixpkgs.nixlore.dev>
References: <589584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589584/commits/ee0f7f381cff55af664e0f9c481c4e04595524c0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/haveniaq/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/haveniaq/default.nix

diff --git a/pkgs/development/python-modules/haveniaq/default.nix b/pkgs/development/python-modules/haveniaq/default.nix
new file mode 100644
index 000000000000..9f898612c209
--- /dev/null
+++ b/pkgs/development/python-modules/haveniaq/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "haveniaq";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "krhtzoa";
+    repo = "haveniaq-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cJyjXnWD9qC3q+Hu3JBrmAdtEOslP8+6YQBBMFunBBk=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "haveniaq" ];
+
+  meta = {
+    description = "Async Python client for HAVEN IAQ local HTTP APIs";
+    homepage = "https://github.com/krhtzoa/haveniaq-python";
+    changelog = "https://github.com/krhtzoa/haveniaq-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d398202ea5..46a936fa1e02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7687,6 +7687,8 @@ self: super: with self; {
 
   hatchling = callPackage ../development/python-modules/hatchling { };
 
+  haveniaq = callPackage ../development/python-modules/haveniaq { };
+
   haversine = callPackage ../development/python-modules/haversine { };
 
   hawkauthlib = callPackage ../development/python-modules/hawkauthlib { };
