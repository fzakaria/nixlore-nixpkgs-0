From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pybase62: init at 0.5.0
Date: Tue, 09 Jun 2026 10:30:07 +0000
Message-ID: <529868.patch.19c5f7bd7c31@nixpkgs.nixlore.dev>
In-Reply-To: <529868@nixpkgs.nixlore.dev>
References: <529868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529868/commits/19c5f7bd7c31966d28dbd39182806d005845e4f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for base62 encoding

https://github.com/suminb/base62
---
 .../python-modules/pybase62/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybase62/default.nix

diff --git a/pkgs/development/python-modules/pybase62/default.nix b/pkgs/development/python-modules/pybase62/default.nix
new file mode 100644
index 000000000000..eb0128481761
--- /dev/null
+++ b/pkgs/development/python-modules/pybase62/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pybase62";
+  version = "0.5.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "suminb";
+    repo = "base62";
+    tag = finalAttrs.version;
+    hash = "sha256-/H16MT3mKCdXItoeOn1LWTHlgWmtwJdQHUaCp18eMz0=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "base62" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Module for base62 encoding";
+    homepage = "https://github.com/suminb/base62";
+    changelog = "https://github.com/suminb/base62/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2WithViews;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9940f1ae2498..2cdd34dba034 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13617,6 +13617,8 @@ self: super: with self; {
 
   pybars3 = callPackage ../development/python-modules/pybars3 { };
 
+  pybase62 = callPackage ../development/python-modules/pybase62 { };
+
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
   pybbox = callPackage ../development/python-modules/pybbox { };
