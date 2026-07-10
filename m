From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-llms-txt: init at 0.7.1
Date: Fri, 10 Jul 2026 13:46:51 +0000
Message-ID: <540348.patch.d2260f0cd7ff@nixpkgs.nixlore.dev>
In-Reply-To: <540348@nixpkgs.nixlore.dev>
References: <540348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540348/commits/d2260f0cd7ff762f23c6e7ff87ce9be41f074bd7
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-llms-txt/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-llms-txt/default.nix

diff --git a/pkgs/development/python-modules/sphinx-llms-txt/default.nix b/pkgs/development/python-modules/sphinx-llms-txt/default.nix
new file mode 100644
index 000000000000..cf7003a9aa3d
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-llms-txt/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  sphinx,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "sphinx-llms-txt";
+  version = "0.7.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jdillard";
+    repo = "sphinx-llms-txt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9uj5UYl6/TppGd3zuGUpxiY9U6/65ffWDPKaX7ut4zg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    sphinx
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sphinx_llms_txt" ];
+
+  meta = {
+    description = "llms.txt generator for Sphinx";
+    homepage = "https://github.com/jdillard/sphinx-llms-txt";
+    changelog = "https://github.com/jdillard/sphinx-llms-txt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d1906efcd4..40701ed56607 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18769,6 +18769,8 @@ self: super: with self; {
     callPackage ../development/python-modules/sphinx-last-updated-by-git
       { };
 
+  sphinx-llms-txt = callPackage ../development/python-modules/sphinx-llms-txt { };
+
   sphinx-lv2-theme = callPackage ../development/python-modules/sphinx-lv2-theme { };
 
   sphinx-markdown-builder = callPackage ../development/python-modules/sphinx-markdown-builder { };
