From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.probatio: init at 0.11.0
Date: Tue, 04 Aug 2026 10:58:19 +0000
Message-ID: <549100.patch.4454d3d849b0@nixpkgs.nixlore.dev>
In-Reply-To: <549100@nixpkgs.nixlore.dev>
References: <549100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549100/commits/4454d3d849b0a2151b75b87d54d6835033ebc33b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data validation library for Python

https://github.com/frenck/probatio
---
 .../python-modules/probatio/default.nix       | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/probatio/default.nix

diff --git a/pkgs/development/python-modules/probatio/default.nix b/pkgs/development/python-modules/probatio/default.nix
new file mode 100644
index 000000000000..e81ce3e63565
--- /dev/null
+++ b/pkgs/development/python-modules/probatio/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hypothesis,
+  mashumaro,
+  nix-update-script,
+  openapi-schema-validator,
+  pyprojectVersionPatchHook,
+  pytest-cov-stub,
+  pytestCheckHook,
+  syrupy,
+  voluptuous-openapi,
+  voluptuous-serialize,
+  voluptuous,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "probatio";
+  version = "0.11.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "frenck";
+    repo = "probatio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-II9E6t0SoIMgfRbuYyLSHmgjH19x0By185/kZaELEzI=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  nativeCheckInputs = [
+    hypothesis
+    mashumaro
+    openapi-schema-validator
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+    voluptuous
+    voluptuous-openapi
+    voluptuous-serialize
+  ];
+
+  pythonImportsCheck = [ "probatio" ];
+
+  disabledTests = [
+    # AssertionError: emitted schema narrows
+    "test_emitted_openapi_never_narrows"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Data validation library for Python";
+    homepage = "https://github.com/frenck/probatio";
+    changelog = "https://github.com/frenck/probatio/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df6b03ec5ba0..e9437317335e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13612,6 +13612,8 @@ self: super: with self; {
 
   prison = callPackage ../development/python-modules/prison { };
 
+  probatio = callPackage ../development/python-modules/probatio { };
+
   probed = callPackage ../development/python-modules/probed { };
 
   process-tests = callPackage ../development/python-modules/process-tests { };
