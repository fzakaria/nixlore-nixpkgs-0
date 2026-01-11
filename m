From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python313Packages.flowsint-types: init at 1.0.0
Date: Sun, 11 Jan 2026 21:54:52 +0000
Message-ID: <479162.patch.326bf4b4d510@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/326bf4b4d510f077f741645082f14a57b5b19bf7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pydantic models for flowsint

https://github.com/reconurge/flowsint/blob/main/flowsint-types
---
 .../python-modules/flowsint-types/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/flowsint-types/default.nix

diff --git a/pkgs/development/python-modules/flowsint-types/default.nix b/pkgs/development/python-modules/flowsint-types/default.nix
new file mode 100644
index 000000000000..2a90f16920cf
--- /dev/null
+++ b/pkgs/development/python-modules/flowsint-types/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  email-validator,
+  fetchFromGitHub,
+  flowsint,
+  phonenumbers,
+  poetry-core,
+  pydantic,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flowsint-types";
+  pyproject = true;
+
+  inherit (flowsint) src version;
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    email-validator
+    phonenumbers
+    pydantic
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "flowsint_types" ];
+
+  meta = {
+    description = "Pydantic models for flowsint";
+    homepage = "https://github.com/reconurge/flowsint/blob/main/flowsint-types";
+    changelog = "https://github.com/reconurge/flowsint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd369638c47a..b3aa7327b183 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5902,6 +5902,8 @@ self: super: with self; {
 
   flowmc = callPackage ../development/python-modules/flowmc { };
 
+  flowsint-types = callPackage ../development/python-modules/flowsint-types { };
+
   fluent-logger = callPackage ../development/python-modules/fluent-logger { };
 
   fluent-pygments = callPackage ../development/python-modules/python-fluent/fluent-pygments.nix { };
