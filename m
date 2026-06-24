From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.simp-sexp: init at 0.3.1
Date: Wed, 24 Jun 2026 19:47:33 +0000
Message-ID: <535053.patch.4646c3370431@nixpkgs.nixlore.dev>
In-Reply-To: <535053@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053/commits/4646c3370431fb02a9524a631fd8a467eaaf631b
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by SKiDL 2.2.1.

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../python-modules/simp-sexp/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/simp-sexp/default.nix

diff --git a/pkgs/development/python-modules/simp-sexp/default.nix b/pkgs/development/python-modules/simp-sexp/default.nix
new file mode 100644
index 000000000000..1de9a4feeeac
--- /dev/null
+++ b/pkgs/development/python-modules/simp-sexp/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "simp-sexp";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "simp_sexp";
+    inherit (finalAttrs) version;
+    hash = "sha256-/oX60pEHmrW8oYHCKCguJbwN9wdBwN7lk6Qha4eYC1o=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "simp_sexp" ];
+
+  meta = {
+    description = "Simple S-expression parser";
+    homepage = "https://github.com/devbisme/simp_sexp";
+    changelog = "https://github.com/devbisme/simp_sexp/blob/v${finalAttrs.version}/HISTORY.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3cb3778fdd7..cec54fdcba94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18131,6 +18131,8 @@ self: super: with self; {
 
   simber = callPackage ../development/python-modules/simber { };
 
+  simp-sexp = callPackage ../development/python-modules/simp-sexp { };
+
   simpful = callPackage ../development/python-modules/simpful { };
 
   simple-dftd3 = callPackage ../development/libraries/science/chemistry/simple-dftd3/python.nix {
