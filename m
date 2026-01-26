From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cyvest: init at 5.1.4
Date: Mon, 26 Jan 2026 08:35:24 +0000
Message-ID: <483905.patch.a094778ff149@nixpkgs.nixlore.dev>
In-Reply-To: <483905@nixpkgs.nixlore.dev>
References: <483905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483905/commits/a094778ff149a96f3ec6c97b5cab3c5e3e84cec7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cybersecurity Investigation Model

https://github.com/PakitoSec/cyvest
---
 .../python-modules/cyvest/default.nix         | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/cyvest/default.nix

diff --git a/pkgs/development/python-modules/cyvest/default.nix b/pkgs/development/python-modules/cyvest/default.nix
new file mode 100644
index 000000000000..c5915560d69f
--- /dev/null
+++ b/pkgs/development/python-modules/cyvest/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  logurich,
+  pydantic,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pyvis,
+  rich,
+  typing-extensions,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cyvest";
+  version = "5.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PakitoSec";
+    repo = "cyvest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OvAnhasc4iZtfi8olQ4rLaokcaC/b5rYdPPMn2pVYTA=";
+  };
+
+  pythonRelaxDeps = [ "pydantic" ];
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    click
+    logurich
+    pydantic
+    rich
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    visualization = [
+      pyvis
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "cyvest" ];
+
+  meta = {
+    description = "Cybersecurity Investigation Model";
+    homepage = "https://github.com/PakitoSec/cyvest";
+    changelog = "https://github.com/PakitoSec/cyvest/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db9486622984..b68e56a84045 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3456,6 +3456,8 @@ self: super: with self; {
 
   cytoolz = callPackage ../development/python-modules/cytoolz { };
 
+  cyvest = callPackage ../development/python-modules/cyvest { };
+
   dacite = callPackage ../development/python-modules/dacite { };
 
   daemonize = callPackage ../development/python-modules/daemonize { };
