From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.formatron: init at 0.5.0
Date: Mon, 08 Dec 2025 11:29:49 +0000
Message-ID: <468950.patch.026d5656eef7@nixpkgs.nixlore.dev>
In-Reply-To: <468950@nixpkgs.nixlore.dev>
References: <468950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468950/commits/026d5656eef79bbfc2a9b9301798fd6924bdd92a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/formatron/default.nix      | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/formatron/default.nix

diff --git a/pkgs/development/python-modules/formatron/default.nix b/pkgs/development/python-modules/formatron/default.nix
new file mode 100644
index 000000000000..0353fc4d7b8b
--- /dev/null
+++ b/pkgs/development/python-modules/formatron/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  general-sam,
+  setuptools,
+  kbnf,
+  frozendict,
+  jsonschema,
+  pydantic,
+  transformers,
+  vllm,
+}:
+buildPythonPackage rec {
+  pname = "formatron";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Dan-wanna-M";
+    repo = "formatron";
+    rev = "v${version}";
+    hash = "sha256-LQJza8F5wPcQO1y7Ino4slv7zoJMsZBn4LKLWYO9818=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    frozendict
+    general-sam
+    jsonschema
+    kbnf
+    pydantic
+  ];
+
+  optional-dependencies = {
+    transformers = [
+      transformers
+    ];
+    vllm = [
+      vllm
+    ];
+  };
+
+  pythonImportsCheck = [
+    "formatron"
+  ];
+
+  meta = {
+    description = "Control the output format of language models";
+    homepage = "https://github.com/Dan-wanna-M/formatron";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7dd1a1032a10..ae107ab0399e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5685,6 +5685,8 @@ self: super: with self; {
 
   forecast-solar = callPackage ../development/python-modules/forecast-solar { };
 
+  formatron = callPackage ../development/python-modules/formatron { };
+
   formbox = callPackage ../development/python-modules/formbox { };
 
   formencode = callPackage ../development/python-modules/formencode { };
