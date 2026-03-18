From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ppf-datamatrix: init at 0.2
Date: Wed, 18 Mar 2026 06:13:50 +0000
Message-ID: <500933.patch.e3dd0d17eaa4@nixpkgs.nixlore.dev>
In-Reply-To: <500933@nixpkgs.nixlore.dev>
References: <500933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500933/commits/e3dd0d17eaa45bdcad9a1184b8a7be2b4d021fb2
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../python-modules/ppf-datamatrix/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/ppf-datamatrix/default.nix

diff --git a/pkgs/development/python-modules/ppf-datamatrix/default.nix b/pkgs/development/python-modules/ppf-datamatrix/default.nix
new file mode 100644
index 000000000000..1cc755e11ac3
--- /dev/null
+++ b/pkgs/development/python-modules/ppf-datamatrix/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools-scm,
+  fetchFromGitHub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ppf-datamatrix";
+  version = "0.2";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adrianschlatter";
+    repo = "ppf.datamatrix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g6KTUUYDXUlFmV0Rg3Mp23huAb+j+LTWrvY8wuYB90g=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  pythonImportsCheck = [ "ppf.datamatrix" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Pure-python package to generate data matrix codes";
+    homepage = "https://github.com/adrianschlatter/ppf.datamatrix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kurogeek ];
+    changelog = "https://github.com/adrianschlatter/ppf.datamatrix/releases/tag/v${finalAttrs.src.tag}";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd681c56e654..68055668ff44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12727,6 +12727,8 @@ self: super: with self; {
 
   ppdeep = callPackage ../development/python-modules/ppdeep { };
 
+  ppf-datamatrix = callPackage ../development/python-modules/ppf-datamatrix { };
+
   ppft = callPackage ../development/python-modules/ppft { };
 
   ppk2-api = callPackage ../development/python-modules/ppk2-api { };
