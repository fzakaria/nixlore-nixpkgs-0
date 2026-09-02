From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/93] python3Packages.tesla-protocol: init at 2.0.0
Date: Wed, 02 Sep 2026 20:40:12 +0000
Message-ID: <559280.patch.7a68a60ade10@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/7a68a60ade10dbcc473beaa36c7b0efa9fb85701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tesla-protocol/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/tesla-protocol/default.nix

diff --git a/pkgs/development/python-modules/tesla-protocol/default.nix b/pkgs/development/python-modules/tesla-protocol/default.nix
new file mode 100644
index 000000000000..f9d5a4e88afb
--- /dev/null
+++ b/pkgs/development/python-modules/tesla-protocol/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  googleapis-common-protos,
+  lib,
+  protobuf,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tesla-protocol";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Teslemetry";
+    repo = "tesla-protocol";
+    tag = "@teslemetry/tesla-protocol@${finalAttrs.version}";
+    hash = "sha256-Zii0Hq4ow7tyMD2Vsjj8wMF4xAHIAYUHeum3htWcRx4=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/python";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    googleapis-common-protos
+    protobuf
+  ];
+
+  pythonImportsCheck = [ "tesla_protocol" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/Teslemetry/tesla-protocol/releases/tag/${finalAttrs.src.tag}";
+    description = "Tesla vehicle-command, fleet-telemetry and energy protobuf bindings for Python";
+    homepage = "https://github.com/Teslemetry/tesla-protocol";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca1d118c5b6c..085921e791cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20494,6 +20494,8 @@ self: super: with self; {
 
   tesla-powerwall = callPackage ../development/python-modules/tesla-powerwall { };
 
+  tesla-protocol = callPackage ../development/python-modules/tesla-protocol { };
+
   tesla-wall-connector = callPackage ../development/python-modules/tesla-wall-connector { };
 
   teslajsonpy = callPackage ../development/python-modules/teslajsonpy { };
