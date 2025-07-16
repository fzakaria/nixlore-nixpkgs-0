From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.abnf: init at 2.3.1
Date: Wed, 16 Jul 2025 23:06:44 +0000
Message-ID: <425946.patch.c361e483a1e5@nixpkgs.nixlore.dev>
In-Reply-To: <425946@nixpkgs.nixlore.dev>
References: <425946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425946/commits/c361e483a1e5c9f34e84bd838b42f6f65db7d670
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/abnf/default.nix           | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/abnf/default.nix

diff --git a/pkgs/development/python-modules/abnf/default.nix b/pkgs/development/python-modules/abnf/default.nix
new file mode 100644
index 000000000000..9bde33d88697
--- /dev/null
+++ b/pkgs/development/python-modules/abnf/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
+  tox,
+}:
+buildPythonPackage rec {
+  pname = "abnf";
+  version = "2.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "declaresub";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-DyVJQ682cGPAzwSGAFTh9gWGwnyDiaq6j7VhD6KSj/o=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    tox
+  ];
+
+  meta = {
+    description = "Python parser generator for ABNF grammars ";
+    homepage = "https://github.com/declaresub/abnf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ feyorsh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6669372f0255..57da4cc27fa1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -37,6 +37,8 @@ self: super: with self; {
 
   abjad = callPackage ../development/python-modules/abjad { };
 
+  abnf = callPackage ../development/python-modules/abnf { };
+
   about-time = callPackage ../development/python-modules/about-time { };
 
   absl-py = callPackage ../development/python-modules/absl-py { };
