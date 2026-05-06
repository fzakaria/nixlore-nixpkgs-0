From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.djangorestframework-api-key: init at 3.1.0
Date: Wed, 06 May 2026 11:14:09 +0000
Message-ID: <517277.patch.3297d4b1ea3e@nixpkgs.nixlore.dev>
In-Reply-To: <517277@nixpkgs.nixlore.dev>
References: <517277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517277/commits/3297d4b1ea3e4a5ffba65d6fd9d31c1b932f3536
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangorestframework-api-key/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/djangorestframework-api-key/default.nix

diff --git a/pkgs/development/python-modules/djangorestframework-api-key/default.nix b/pkgs/development/python-modules/djangorestframework-api-key/default.nix
new file mode 100644
index 000000000000..1cb31b3314df
--- /dev/null
+++ b/pkgs/development/python-modules/djangorestframework-api-key/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  wheel,
+  packaging,
+}:
+
+buildPythonPackage rec {
+  pname = "djangorestframework-api-key";
+  version = "3.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "florimondmanca";
+    repo = "djangorestframework-api-key";
+    tag = "v${version}";
+    hash = "sha256-TyYSO3OQslipl2T5BtsTABaTJD4HMCX61TOZXNR+lXE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  dependencies = [
+    packaging
+  ];
+
+  pythonImportsCheck = [
+    "rest_framework_api_key"
+  ];
+
+  meta = {
+    description = "API key permissions for Django REST Framework";
+    homepage = "https://github.com/florimondmanca/djangorestframework-api-key";
+    changelog = "https://github.com/florimondmanca/djangorestframework-api-key/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f7e9ccb09e0..987b4c6b96fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4479,6 +4479,10 @@ self: super: with self; {
 
   djangorestframework = callPackage ../development/python-modules/djangorestframework { };
 
+  djangorestframework-api-key =
+    callPackage ../development/python-modules/djangorestframework-api-key
+      { };
+
   djangorestframework-camel-case =
     callPackage ../development/python-modules/djangorestframework-camel-case
       { };
