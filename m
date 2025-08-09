From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-open-router: init at 0.3.1
Date: Sat, 09 Aug 2025 17:31:03 +0000
Message-ID: <432312.patch.b531aec6418c@nixpkgs.nixlore.dev>
In-Reply-To: <432312@nixpkgs.nixlore.dev>
References: <432312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432312/commits/b531aec6418c2cf404a91fd87687a3deebc9245f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-open-router/default.nix            | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-open-router/default.nix

diff --git a/pkgs/development/python-modules/python-open-router/default.nix b/pkgs/development/python-modules/python-open-router/default.nix
new file mode 100644
index 000000000000..76abdf1da097
--- /dev/null
+++ b/pkgs/development/python-modules/python-open-router/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  aiohttp,
+  yarl,
+  mashumaro,
+  orjson,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  aioresponses,
+  syrupy,
+}:
+
+buildPythonPackage rec {
+  pname = "python-open-router";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "joostlek";
+    repo = "python-open-router";
+    tag = "v${version}";
+    hash = "sha256-EoLBlgXKrAo2DKOuLGvN3MbWIJIG+Ehtznegnq3VX44=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    yarl
+    mashumaro
+    orjson
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    aioresponses
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "python_open_router" ];
+
+  meta = {
+    description = "Asynchronous Python client for Open Router";
+    homepage = "https://github.com/joostlek/python-open-router";
+    changelog = "https://github.com/joostlek/python-open-router/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4870605e1404..3f618c5dd799 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14735,6 +14735,8 @@ self: super: with self; {
 
   python-on-whales = callPackage ../development/python-modules/python-on-whales { };
 
+  python-open-router = callPackage ../development/python-modules/python-open-router { };
+
   python-opendata-transport = callPackage ../development/python-modules/python-opendata-transport { };
 
   python-openems = callPackage ../development/python-modules/python-openems { };
