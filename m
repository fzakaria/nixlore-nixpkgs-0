From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3.pkgs.covdefaults: init at 2.3.0
Date: Sat, 20 Dec 2025 18:44:19 +0000
Message-ID: <472785.patch.0b64e1b3fdc9@nixpkgs.nixlore.dev>
In-Reply-To: <472785@nixpkgs.nixlore.dev>
References: <472785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472785/commits/0b64e1b3fdc91782e26a6507b16340a1d012e197
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/covdefaults/default.nix    | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/covdefaults/default.nix

diff --git a/pkgs/development/python-modules/covdefaults/default.nix b/pkgs/development/python-modules/covdefaults/default.nix
new file mode 100644
index 000000000000..5be1bd92841a
--- /dev/null
+++ b/pkgs/development/python-modules/covdefaults/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  coverage,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "covdefaults";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "asottile";
+    repo = "covdefaults";
+    rev = "v${version}";
+    hash = "sha256-/RqqvGL2a6sCNe5HrJ9Ty5SlingQ+dblVtGYd+z8ZKw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    coverage
+  ];
+
+  disabledTests = [
+    # AttributeError: type object 'Plugins' has no attribute 'load_plugins'
+    #
+    # Apparently, known issue in coverage>=7.7.0, although I didn't find
+    # changelog entry about it.
+    #      ~kaction 2025-12-16
+    #
+    # => https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1107612
+    "test_coverage_init"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "A coverage plugin to provide sensible default settings";
+    homepage = "https://github.com/asottile/covdefaults";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27d887d0fc97..22cd7a8812ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3160,6 +3160,8 @@ self: super: with self; {
 
   courlan = callPackage ../development/python-modules/courlan { };
 
+  covdefaults = callPackage ../development/python-modules/covdefaults { };
+
   coverage = callPackage ../development/python-modules/coverage { };
 
   coveralls = callPackage ../development/python-modules/coveralls { };
