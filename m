From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyperpyyaml: unpin ruamel
Date: Fri, 20 Mar 2026 12:48:52 +0000
Message-ID: <501624.patch.10e34367115e@nixpkgs.nixlore.dev>
In-Reply-To: <501624@nixpkgs.nixlore.dev>
References: <501624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501624/commits/10e34367115e2fb283cb9adcbc76b0c9d2978cd1
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperpyyaml/default.nix  | 8 ++++++--
 .../python-modules/hyperpyyaml/unpin-ruamel-yaml.patch   | 9 +++++++++
 2 files changed, 15 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/hyperpyyaml/unpin-ruamel-yaml.patch

diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
index 0c9ebca66166..2ce4cae573d1 100644
--- a/pkgs/development/python-modules/hyperpyyaml/default.nix
+++ b/pkgs/development/python-modules/hyperpyyaml/default.nix
@@ -30,18 +30,22 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  patches = [ ./unpin-ruamel-yaml.patch ];
+
   dependencies = [
     pyyaml
     ruamel-yaml
   ];
 
+  pythonRelaxDeps = [
+    "ruamel-yaml"
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "hyperpyyaml" ];
 
   meta = {
-    # https://github.com/speechbrain/HyperPyYAML/pull/32
-    broken = lib.versionAtLeast ruamel-yaml.version "0.19";
     description = "Extensions to YAML syntax for better python interaction";
     homepage = "https://github.com/speechbrain/HyperPyYAML";
     changelog = "https://github.com/speechbrain/HyperPyYAML/releases/tag/${src.tag}";
diff --git a/pkgs/development/python-modules/hyperpyyaml/unpin-ruamel-yaml.patch b/pkgs/development/python-modules/hyperpyyaml/unpin-ruamel-yaml.patch
new file mode 100644
index 000000000000..8e33adc54aab
--- /dev/null
+++ b/pkgs/development/python-modules/hyperpyyaml/unpin-ruamel-yaml.patch
@@ -0,0 +1,9 @@
+diff --git a/setup.py b/setup.py
+--- a/setup.py
++++ b/setup.py
+@@ -18,5 +18,5 @@ setuptools.setup(
+     ],
+     packages=["hyperpyyaml"],
+-    install_requires=["pyyaml>=5.1", "ruamel.yaml>=0.17.28,<0.19.0"],
++    install_requires=["pyyaml>=5.1", "ruamel.yaml>=0.17.28"],
+ )
