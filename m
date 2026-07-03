From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.patchright: init at 1.58.0
Date: Fri, 03 Jul 2026 08:46:57 +0000
Message-ID: <538059.patch.2920ff399d36@nixpkgs.nixlore.dev>
In-Reply-To: <538059@nixpkgs.nixlore.dev>
References: <538059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538059/commits/2920ff399d36fdffc2c26c2d93241fa3fae670d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undetected Python version of the Playwright testing and automation
library

https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python
---
 .../python-modules/patchright/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/patchright/default.nix

diff --git a/pkgs/development/python-modules/patchright/default.nix b/pkgs/development/python-modules/patchright/default.nix
new file mode 100644
index 000000000000..f36176539867
--- /dev/null
+++ b/pkgs/development/python-modules/patchright/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  playwright,
+  setuptools,
+  toml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "patchright";
+  version = "1.58.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kaliiiiiiiiii-Vinyzu";
+    repo = "patchright-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-msV0CbVbTDSAB1BgxkUOpuzQDr8vMK2/wxJy1SSUU80=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    playwright
+    toml
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  # pythonImportsCheck disabled: module attempts filesystem writes at import time
+  pythonImportsCheck = [ ];
+
+  meta = {
+    description = "Undetected Python version of the Playwright testing and automation library";
+    homepage = "https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python";
+    changelog = "https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22bb66f98868..ea234bf8c583 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12563,6 +12563,8 @@ self: super: with self; {
 
   patchpy = callPackage ../development/python-modules/patchpy { };
 
+  patchright = callPackage ../development/python-modules/patchright { };
+
   path = callPackage ../development/python-modules/path { };
 
   path-and-address = callPackage ../development/python-modules/path-and-address { };
