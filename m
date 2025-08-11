From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typed-argparse: init at 0.3.1-unstable-2025-05-09
Date: Mon, 11 Aug 2025 13:03:58 +0000
Message-ID: <432796.patch.70d2779bdb96@nixpkgs.nixlore.dev>
In-Reply-To: <432796@nixpkgs.nixlore.dev>
References: <432796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432796/commits/70d2779bdb9618c696a6271f064f99580a3fb4ff
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typed-argparse/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/typed-argparse/default.nix

diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
new file mode 100644
index 000000000000..4b15c9318a77
--- /dev/null
+++ b/pkgs/development/python-modules/typed-argparse/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+buildPythonPackage {
+  pname = "typed-argparse";
+  version = "0.3.1-unstable-2025-05-09";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "typed-argparse";
+    repo = "typed-argparse";
+    rev = "989887701c5b4e8c835fac60d6124a9efa557e6f";
+    hash = "sha256-RgOHIjODBacZdUMCrazZxhQerHtZrNO0BBXPkWPN47o=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ typing-extensions ];
+
+  pythonImportsCheck = [ "typed_argparse" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  meta = {
+    description = "Type-safe Python argument parsing";
+    homepage = "https://typed-argparse.github.io/typed-argparse/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.me-and ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 009c0093e8fa..b4f4d73c38e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18534,6 +18534,8 @@ self: super: with self; {
     inherit (pkgs) file zlib;
   };
 
+  typed-argparse = callPackage ../development/python-modules/typed-argparse { };
+
   typed-settings = callPackage ../development/python-modules/typed-settings { };
 
   typedmonarchmoney = callPackage ../development/python-modules/typedmonarchmoney { };
