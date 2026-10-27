From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.copr: init at 2.7
Date: Tue, 27 Oct 2026 13:43:21 +0000
Message-ID: <579657.patch.b9cdb827431f@nixpkgs.nixlore.dev>
In-Reply-To: <579657@nixpkgs.nixlore.dev>
References: <579657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579657/commits/b9cdb827431f3089a7d3ad77eb4a9a6d284fc228
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../python-modules/copr/default.nix           | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/copr/default.nix

diff --git a/pkgs/development/python-modules/copr/default.nix b/pkgs/development/python-modules/copr/default.nix
new file mode 100644
index 000000000000..ed8c02a48be4
--- /dev/null
+++ b/pkgs/development/python-modules/copr/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  filelock,
+  munch,
+  requests,
+  requests-toolbelt,
+  requests-gssapi,
+  pytestCheckHook,
+  responses,
+}:
+
+buildPythonPackage rec {
+  pname = "copr";
+  version = "2.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Q6qohAA0JcxFb19uZQsTicpqsSrqpvwJ5RChzKfB8SI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    filelock
+    munch
+    requests
+    requests-toolbelt
+    setuptools
+  ];
+
+  optional-dependencies = {
+    gssapi = [ requests-gssapi ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "copr" ];
+
+  meta = {
+    description = "Python client for the Copr build service";
+    homepage = "https://github.com/fedora-copr/copr";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ katexochen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8517f8a53971..e89c1bf03967 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3697,6 +3697,8 @@ self: super: with self; {
 
   copier-template-tester = callPackage ../development/python-modules/copier-template-tester { };
 
+  copr = callPackage ../development/python-modules/copr { };
+
   copykitten = callPackage ../development/python-modules/copykitten { };
 
   coq-tools = callPackage ../development/python-modules/coq-tools { };
