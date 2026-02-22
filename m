From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fressnapftracker: init at 0.2.2
Date: Sun, 22 Feb 2026 20:46:27 +0000
Message-ID: <493130.patch.1bca5da79cc5@nixpkgs.nixlore.dev>
In-Reply-To: <493130@nixpkgs.nixlore.dev>
References: <493130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493130/commits/1bca5da79cc5714d55f0d11b027bb5e665185077
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asynchronous Python client for the Fressnapf Tracker GPS API.

https://github.com/eifinger/fressnapftracker
---
 .../fressnapftracker/default.nix              | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/fressnapftracker/default.nix

diff --git a/pkgs/development/python-modules/fressnapftracker/default.nix b/pkgs/development/python-modules/fressnapftracker/default.nix
new file mode 100644
index 000000000000..5f41c7fd723e
--- /dev/null
+++ b/pkgs/development/python-modules/fressnapftracker/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+  pydantic,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+  respx,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fressnapftracker";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "eifinger";
+    repo = "fressnapftracker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gJsE/1HnUXEDa5Y7eLtHexx+G00MGQDZJu3pui9OeMM=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    httpx
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+    respx
+  ];
+
+  pythonImportsCheck = [ "fressnapftracker" ];
+
+  meta = {
+    description = "Asynchronous Python client for the Fressnapf Tracker GPS API";
+    homepage = "https://github.com/eifinger/fressnapftracker";
+    changelog = "https://github.com/eifinger/fressnapftracker/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb6a3121815c..1ae0e7ace70e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5841,6 +5841,8 @@ self: super: with self; {
 
   frelatage = callPackage ../development/python-modules/frelatage { };
 
+  fressnapftracker = callPackage ../development/python-modules/fressnapftracker { };
+
   freud = callPackage ../development/python-modules/freud { };
 
   frictionless = callPackage ../development/python-modules/frictionless { };
