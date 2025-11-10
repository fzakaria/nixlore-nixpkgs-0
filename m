From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.openfisca-country-template: init at 8.0.1
Date: Mon, 10 Nov 2025 14:11:34 +0000
Message-ID: <460355.patch.26bc90f5ab0c@nixpkgs.nixlore.dev>
In-Reply-To: <460355@nixpkgs.nixlore.dev>
References: <460355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460355/commits/26bc90f5ab0c18ed1d852d57b983541b27416560
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openfisca-country-template/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/openfisca-country-template/default.nix

diff --git a/pkgs/development/python-modules/openfisca-country-template/default.nix b/pkgs/development/python-modules/openfisca-country-template/default.nix
new file mode 100644
index 000000000000..890f0d7e219b
--- /dev/null
+++ b/pkgs/development/python-modules/openfisca-country-template/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  openfisca-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openfisca-country-template";
+  version = "8.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openfisca";
+    repo = "country-template";
+    tag = finalAttrs.version;
+    hash = "sha256-9EP5RjyX2EfmxdWozP6eDeMREVduTD9vxpxdj1niLtg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    openfisca-core
+  ]
+  ++ openfisca-core.optional-dependencies.web-api;
+
+  pythonImportsCheck = [
+    "openfisca_country_template"
+  ];
+
+  meta = {
+    description = "Start modelling the tax and benefit system of your country in a few minutes";
+    homepage = "https://github.com/openfisca/country-template";
+    changelog = "https://github.com/openfisca/country-template/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e6bbc599564..adb0410ad72f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11585,6 +11585,10 @@ self: super: with self; {
 
   openfisca-core = callPackage ../development/python-modules/openfisca-core { };
 
+  openfisca-country-template =
+    callPackage ../development/python-modules/openfisca-country-template
+      { };
+
   openhomedevice = callPackage ../development/python-modules/openhomedevice { };
 
   openidc-client = callPackage ../development/python-modules/openidc-client { };
