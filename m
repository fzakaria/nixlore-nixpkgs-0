From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.openfisca-core: init at 43.4.3-unstable-2025-11-10
Date: Mon, 10 Nov 2025 14:11:33 +0000
Message-ID: <460355.patch.1d6278ee60a9@nixpkgs.nixlore.dev>
In-Reply-To: <460355@nixpkgs.nixlore.dev>
References: <460355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460355/commits/1d6278ee60a9e79a1f7e0c61007250dffa4e8156
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openfisca-core/default.nix | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/openfisca-core/default.nix

diff --git a/pkgs/development/python-modules/openfisca-core/default.nix b/pkgs/development/python-modules/openfisca-core/default.nix
new file mode 100644
index 000000000000..17b7de33f2ef
--- /dev/null
+++ b/pkgs/development/python-modules/openfisca-core/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyyaml,
+  dpath,
+  flask,
+  flask-cors,
+  gunicorn,
+  numexpr,
+  numpy,
+  pendulum,
+  psutil,
+  pytest,
+  strenum,
+  sortedcontainers,
+  typing-extensions,
+  pytestCheckHook,
+  werkzeug,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openfisca-core";
+  version = "43.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openfisca";
+    repo = "openfisca-core";
+    tag = finalAttrs.version;
+    hash = "sha256-5eMtgmuxMpOf41A5ohzwMhv5hzAnbQTmf7QSmDUniZg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyyaml
+    dpath
+    numexpr
+    numpy
+    pendulum
+    psutil
+    pytest
+    strenum
+    sortedcontainers
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    web-api = [
+      flask
+      flask-cors
+      gunicorn
+      werkzeug
+    ];
+  };
+
+  pythonRelaxDeps = [
+    "numpy"
+    "psutil"
+    "pytest"
+  ];
+
+  pythonImportsCheck = [
+    "openfisca_core"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ finalAttrs.optional-dependencies.web-api;
+
+  # Circular dependency with openfisca-country-template
+  doCheck = false;
+
+  meta = {
+    description = "OpenFisca core engine. See other repositories for countries-specific code & data";
+    homepage = "https://github.com/openfisca/openfisca-core";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d7b2bdd4fb1..4e6bbc599564 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11583,6 +11583,8 @@ self: super: with self; {
 
   openfga-sdk = callPackage ../development/python-modules/openfga-sdk { };
 
+  openfisca-core = callPackage ../development/python-modules/openfisca-core { };
+
   openhomedevice = callPackage ../development/python-modules/openhomedevice { };
 
   openidc-client = callPackage ../development/python-modules/openidc-client { };
