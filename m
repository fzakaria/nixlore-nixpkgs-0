From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.adbutils: init at 2.12.0
Date: Fri, 29 May 2026 16:11:09 +0000
Message-ID: <525635.patch.9f49d219bfcd@nixpkgs.nixlore.dev>
In-Reply-To: <525635@nixpkgs.nixlore.dev>
References: <525635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525635/commits/9f49d219bfcd63b65f724005e322b0b85cd81809
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adbutils/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/adbutils/default.nix

diff --git a/pkgs/development/python-modules/adbutils/default.nix b/pkgs/development/python-modules/adbutils/default.nix
new file mode 100644
index 000000000000..61787192397b
--- /dev/null
+++ b/pkgs/development/python-modules/adbutils/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  pytestCheckHook,
+  requests,
+  deprecation,
+  retry2,
+  pillow,
+  pbr,
+  stdenv,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "adbutils";
+  version = "2.12.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "openatx";
+    repo = "adbutils";
+    tag = finalAttrs.version;
+    hash = "sha256-zJz4fBekKOUeqBBfBPgGnHXVEKddelqReAQ2CEblObs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  env = {
+    PBR_VERSION = finalAttrs.version;
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  dependencies = [
+    pbr
+    deprecation
+    pillow
+    requests
+    retry2
+  ];
+
+  pythonImportsCheck = [ "adbutils" ];
+
+  meta = {
+    description = "Pure python adb library for google adb service";
+    homepage = "https://github.com/openatx/adbutils";
+    changelog = "https://github.com/openatx/adbutils/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dshatz ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdd6de621e08..d765c05825eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -85,6 +85,8 @@ self: super: with self; {
 
   adblock = callPackage ../development/python-modules/adblock { };
 
+  adbutils = callPackage ../development/python-modules/adbutils { };
+
   add-trailing-comma = callPackage ../development/python-modules/add-trailing-comma { };
 
   addict = callPackage ../development/python-modules/addict { };
