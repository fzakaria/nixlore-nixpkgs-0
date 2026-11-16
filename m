From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.python-google-maps-routing-api: init at 0.0.4
Date: Mon, 16 Nov 2026 14:53:25 +0000
Message-ID: <589054.patch.a10c5e3b5ea0@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/a10c5e3b5ea06d2ebd47f46d7f241430b04ff30d
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-google-maps-routing-api/default.nix

diff --git a/pkgs/development/python-modules/python-google-maps-routing-api/default.nix b/pkgs/development/python-modules/python-google-maps-routing-api/default.nix
new file mode 100644
index 000000000000..5690a151b02e
--- /dev/null
+++ b/pkgs/development/python-modules/python-google-maps-routing-api/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  mashumaro,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-google-maps-routing-api";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tronikos";
+    repo = "python-google-maps-routing-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rpdedeU/2MQ9dESsVPD90vgWeN9emx48G1i1IooZyiM=";
+  };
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
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "google_maps_routing_api" ];
+
+  meta = {
+    description = "Python client library for Google Maps Routes API";
+    homepage = "https://github.com/tronikos/python-google-maps-routing-api";
+    changelog = "https://github.com/tronikos/python-google-maps-routing-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..d1444f1b0cd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17208,6 +17208,10 @@ self: super: with self; {
 
   python-google-drive-api = callPackage ../development/python-modules/python-google-drive-api { };
 
+  python-google-maps-routing-api =
+    callPackage ../development/python-modules/python-google-maps-routing-api
+      { };
+
   python-google-nest = callPackage ../development/python-modules/python-google-nest { };
 
   python-google-weather-api = callPackage ../development/python-modules/python-google-weather-api { };
