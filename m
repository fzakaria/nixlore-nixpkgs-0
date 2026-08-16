From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.sanic-cors: init at 2.2.0
Date: Sun, 16 Aug 2026 22:53:47 +0000
Message-ID: <553463.patch.cc4b12835ddb@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/cc4b12835ddb69d82b7d7e82f02c45c09f825872
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sanic extension for handling Cross Origin Resource Sharing (CORS)

https://github.com/ashleysommer/sanic-cors
---
 .../python-modules/sanic-cors/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/sanic-cors/default.nix

diff --git a/pkgs/development/python-modules/sanic-cors/default.nix b/pkgs/development/python-modules/sanic-cors/default.nix
new file mode 100644
index 000000000000..d70b1c2795da
--- /dev/null
+++ b/pkgs/development/python-modules/sanic-cors/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  packaging,
+  pytestCheckHook,
+  sanic,
+  sanic-testing,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sanic-cors";
+  version = "2.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ashleysommer";
+    repo = "sanic-cors";
+    tag = finalAttrs.version;
+    hash = "sha256-MZlTyP7O7p5bu7wvmMGeUkXD44IuV+Oq5BRdCScci2M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    packaging
+    sanic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    sanic-testing
+  ];
+
+  disabledTestPaths = [
+    # Fails with current Sanic due to stricter duplicate route-name checks
+    "tests/decorator/test_exception_interception.py"
+    "tests/extension/test_app_extension.py"
+  ];
+
+  pythonImportsCheck = [ "sanic_cors" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sanic extension for handling Cross Origin Resource Sharing (CORS)";
+    homepage = "https://github.com/ashleysommer/sanic-cors";
+    changelog = "https://github.com/ashleysommer/sanic-cors/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60c9c878bfc2..c4e9750da5a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18428,6 +18428,8 @@ self: super: with self; {
 
   sanic-auth = callPackage ../development/python-modules/sanic-auth { };
 
+  sanic-cors = callPackage ../development/python-modules/sanic-cors { };
+
   sanic-ext = callPackage ../development/python-modules/sanic-ext { };
 
   sanic-routing = callPackage ../development/python-modules/sanic-routing { };
