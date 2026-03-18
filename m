From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.griffelib: init at 2.0.0
Date: Wed, 18 Mar 2026 20:33:14 +0000
Message-ID: <501138.patch.4d86e3321e64@nixpkgs.nixlore.dev>
In-Reply-To: <501138@nixpkgs.nixlore.dev>
References: <501138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501138/commits/4d86e3321e64c94c557408bf54c5bb2cda6de6b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/griffelib/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/griffelib/default.nix

diff --git a/pkgs/development/python-modules/griffelib/default.nix b/pkgs/development/python-modules/griffelib/default.nix
new file mode 100644
index 000000000000..5e01d59bc861
--- /dev/null
+++ b/pkgs/development/python-modules/griffelib/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  pdm-backend,
+  uv-dynamic-versioning,
+
+  # optional-dependencies
+  pip,
+  platformdirs,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "griffelib";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mkdocstrings";
+    repo = "griffe";
+    tag = finalAttrs.version;
+    hash = "sha256-SiUkgkaHtq2aWraL5BJvItOExTGUQ+e6pQVXEwTM0mk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/griffelib";
+
+  build-system = [
+    hatchling
+    pdm-backend
+    uv-dynamic-versioning
+  ];
+
+  optional-dependencies.pypi = [
+    pip
+    platformdirs
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "griffe"
+  ];
+
+  meta = {
+    description = "Signatures for entire Python programs. Extract the structure, the frame, the skeleton of your project, to generate API documentation or find breaking changes in your API";
+    homepage = "https://github.com/mkdocstrings/griffe";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50226bd2c521..532813458f9d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6708,6 +6708,8 @@ self: super: with self; {
 
   griffe = callPackage ../development/python-modules/griffe { };
 
+  griffelib = callPackage ../development/python-modules/griffelib { };
+
   grip = callPackage ../development/python-modules/grip { };
 
   groestlcoin-hash = callPackage ../development/python-modules/groestlcoin-hash { };
