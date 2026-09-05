From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flow-it-api: init at 0.0.1.1
Date: Sat, 05 Sep 2026 00:41:22 +0000
Message-ID: <560063.patch.989329eea264@nixpkgs.nixlore.dev>
In-Reply-To: <560063@nixpkgs.nixlore.dev>
References: <560063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560063/commits/989329eea264d1caf433128270a82fd997f28e23
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flow-it-api/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/flow-it-api/default.nix

diff --git a/pkgs/development/python-modules/flow-it-api/default.nix b/pkgs/development/python-modules/flow-it-api/default.nix
new file mode 100644
index 000000000000..875798429095
--- /dev/null
+++ b/pkgs/development/python-modules/flow-it-api/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  httpx,
+  pydantic,
+  pytest-asyncio,
+  pytest-httpx,
+  pytestCheckHook,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flow-it-api";
+  version = "0.0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "albertogeniola";
+    repo = "flow-it-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/X/sFtoqIu4lVUXOAgPI3299N2N0adDZILeBnpSL3GM=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    httpx
+    pydantic
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-httpx
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "flow_it_api" ];
+
+  meta = {
+    description = "Python API library client for the FlowIt VMC machine";
+    homepage = "https://github.com/albertogeniola/flow-it-api";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 085921e791cd..32f10e414908 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6343,6 +6343,8 @@ self: super: with self; {
 
   floret = callPackage ../development/python-modules/floret { };
 
+  flow-it-api = callPackage ../development/python-modules/flow-it-api { };
+
   flow-record = callPackage ../development/python-modules/flow-record { };
 
   flower = callPackage ../development/python-modules/flower { };
