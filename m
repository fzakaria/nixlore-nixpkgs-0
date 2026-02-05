From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.atomic-red-team: init at 0.1.0-unstable-2026-01-20
Date: Thu, 05 Feb 2026 10:36:19 +0000
Message-ID: <487194.patch.f4ebb677cd8c@nixpkgs.nixlore.dev>
In-Reply-To: <487194@nixpkgs.nixlore.dev>
References: <487194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487194/commits/f4ebb677cd8ca3edcde044b174b1554f676c2459
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Detection tests based on MITRE's ATT&CK

https://github.com/redcanaryco/atomic-red-team
---
 .../atomic-red-team/default.nix               | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/atomic-red-team/default.nix

diff --git a/pkgs/development/python-modules/atomic-red-team/default.nix b/pkgs/development/python-modules/atomic-red-team/default.nix
new file mode 100644
index 000000000000..a1c0602a7562
--- /dev/null
+++ b/pkgs/development/python-modules/atomic-red-team/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hypothesis,
+  jsonschema,
+  poetry-core,
+  pydantic,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  ruamel-yaml,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "atomic-red-team";
+  version = "0.1.0-unstable-2026-01-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "redcanaryco";
+    repo = "atomic-red-team";
+    rev = "a1e6fd545421d6acf4e97d9c6737de31512cb41a";
+    hash = "sha256-ZOmQ5NEn4ZTUQ3/fytGfWYqpHluWc8BwC7wBnYysyLU=";
+  };
+
+  pythonRelaxDeps = [
+    "hypothesis"
+    "jsonschema"
+    "pydantic"
+    "pytest"
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    hypothesis
+    jsonschema
+    pydantic
+    pyyaml
+    requests
+    ruamel-yaml
+    typer
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "atomic_red_team" ];
+
+  meta = {
+    description = "Detection tests based on MITRE's ATT&CK";
+    homepage = "https://github.com/redcanaryco/atomic-red-team";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 566ff9ef990e..bd73bec42d57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1140,6 +1140,8 @@ self: super: with self; {
 
   atom = callPackage ../development/python-modules/atom { };
 
+  atomic-red-team = callPackage ../development/python-modules/atomic-red-team { };
+
   atomiclong = callPackage ../development/python-modules/atomiclong { };
 
   atomicwrites = callPackage ../development/python-modules/atomicwrites { };
