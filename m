From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.ida-domain: init at 0.5.0
Date: Wed, 03 Jun 2026 14:42:46 +0000
Message-ID: <527591.patch.0c4de8f4ae93@nixpkgs.nixlore.dev>
In-Reply-To: <527591@nixpkgs.nixlore.dev>
References: <527591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527591/commits/0c4de8f4ae939dd765b8ad82e767904d4a9f9c27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python interface for IDA Pro reverse engineering platform

https://github.com/HexRaysSA/ida-domain
---
 .../python-modules/ida-domain/default.nix     | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/ida-domain/default.nix

diff --git a/pkgs/development/python-modules/ida-domain/default.nix b/pkgs/development/python-modules/ida-domain/default.nix
new file mode 100644
index 000000000000..3574a4ee0c93
--- /dev/null
+++ b/pkgs/development/python-modules/ida-domain/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  graphviz,
+  idapro,
+  nix-update-script,
+  packaging,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+  typing-extensions,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ida-domain";
+  version = "0.5.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "HexRaysSA";
+    repo = "ida-domain";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oa3VQgWDEr4tPQ166EugfS7QrW1DlRb/hwypwKP+Xv4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    idapro
+    packaging
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    graphviz
+    pytest-cov-stub
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # Requires IDE to be installed
+  doCheck = false;
+
+  # pythonImportsCheck = [ "ida_domain" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python interface for IDA Pro reverse engineering platform";
+    homepage = "https://github.com/HexRaysSA/ida-domain";
+    changelog = "https://github.com/HexRaysSA/ida-domain/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 135ce8ef887d..af9ef012f7fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7493,6 +7493,8 @@ self: super: with self; {
 
   id = callPackage ../development/python-modules/id { };
 
+  ida-domain = callPackage ../development/python-modules/ida-domain { };
+
   idapro = callPackage ../development/python-modules/idapro { };
 
   idasen = callPackage ../development/python-modules/idasen { };
