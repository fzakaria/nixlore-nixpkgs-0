From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nrgkick-api: init at 1.3.1
Date: Thu, 01 Jan 2026 22:13:36 +0000
Message-ID: <476060.patch.7c087ae523c3@nixpkgs.nixlore.dev>
In-Reply-To: <476060@nixpkgs.nixlore.dev>
References: <476060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476060/commits/7c087ae523c3e0bb73ca978ada8a0fe290e106d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python client for NRGkick Gen2 EV charger local REST API

https://github.com/andijakl/nrgkick-api
---
 .../python-modules/nrgkick-api/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/nrgkick-api/default.nix

diff --git a/pkgs/development/python-modules/nrgkick-api/default.nix b/pkgs/development/python-modules/nrgkick-api/default.nix
new file mode 100644
index 000000000000..a117aa1b1e8d
--- /dev/null
+++ b/pkgs/development/python-modules/nrgkick-api/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  aiohttp,
+  aresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "nrgkick-api";
+  version = "1.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andijakl";
+    repo = "nrgkick-api";
+    tag = "v${version}";
+    hash = "sha256-aVYDyLeMkyagPogP337bO88iwtt/BNS2nEzFv0l4TSA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "nrgkick_api" ];
+
+  meta = {
+    description = "Python client for NRGkick Gen2 EV charger local REST API";
+    homepage = "https://github.com/andijakl/nrgkick-api";
+    changelog = "https://github.com/andijakl/nrgkick-api/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d37154edde5..e694e1c1fcfc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10966,6 +10966,8 @@ self: super: with self; {
 
   npyscreen = callPackage ../development/python-modules/npyscreen { };
 
+  nrgkick-api = callPackage ../development/python-modules/nrgkick-api { };
+
   nsapi = callPackage ../development/python-modules/nsapi { };
 
   nskeyedunarchiver = callPackage ../development/python-modules/nskeyedunarchiver { };
