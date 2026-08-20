From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.onvif-python: init at 0.2.10
Date: Thu, 20 Aug 2026 23:00:47 +0000
Message-ID: <554848.patch.5d219d4e8389@nixpkgs.nixlore.dev>
In-Reply-To: <554848@nixpkgs.nixlore.dev>
References: <554848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554848/commits/5d219d4e838987743aec78b674ab52acd73f180c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for ONVIF-compliant devices

https://github.com/nirsimetri/onvif-python
---
 .../python-modules/onvif-python/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/onvif-python/default.nix

diff --git a/pkgs/development/python-modules/onvif-python/default.nix b/pkgs/development/python-modules/onvif-python/default.nix
new file mode 100644
index 000000000000..93b9128ea049
--- /dev/null
+++ b/pkgs/development/python-modules/onvif-python/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  zeep,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "onvif-python";
+  version = "0.2.10";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nirsimetri";
+    repo = "onvif-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0CaL9vyWIMpU5YGxooCNSMVWWIWJLucok61c3L7agQg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    zeep
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "onvif" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library for ONVIF-compliant devices";
+    homepage = "https://github.com/nirsimetri/onvif-python";
+    changelog = "https://github.com/nirsimetri/onvif-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0492a6bbc13a..c650f6909951 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12452,6 +12452,8 @@ self: super: with self; {
 
   onvif-parsers = callPackage ../development/python-modules/onvif-parsers { };
 
+  onvif-python = callPackage ../development/python-modules/onvif-python { };
+
   onvif-zeep = callPackage ../development/python-modules/onvif-zeep { };
 
   onvif-zeep-async = callPackage ../development/python-modules/onvif-zeep-async { };
