From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.merge-args: init at 0.1.5
Date: Tue, 12 Aug 2025 17:23:14 +0000
Message-ID: <433145.patch.e90b089065eb@nixpkgs.nixlore.dev>
In-Reply-To: <433145@nixpkgs.nixlore.dev>
References: <433145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433145/commits/e90b089065ebe9e6cfe58f8948e5132cff3c1533
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/merge-args/default.nix     | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/merge-args/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b14e97dbcd0c..9e7be31ce771 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15146,6 +15146,12 @@
     github = "m1dugh";
     githubId = 42266017;
   };
+  matrixman = {
+    name = "Matt Rixman";
+    email = "nixpkgs@matt.rixman.org";
+    github = "MatrixManAtYrService";
+    githubId = 5834582;
+  };
   ma27 = {
     email = "maximilian@mbosch.me";
     matrix = "@ma27:nicht-so.sexy";
diff --git a/pkgs/development/python-modules/merge-args/default.nix b/pkgs/development/python-modules/merge-args/default.nix
new file mode 100644
index 000000000000..ee954489438c
--- /dev/null
+++ b/pkgs/development/python-modules/merge-args/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "merge-args";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kwpolska";
+    repo = "merge_args";
+    tag = "v${version}";
+    hash = "sha256-e98nmg3OsSgUiLgqs4Z4O1vx/NdegX50BadFCzw9qtY=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "merge_args" ];
+
+  meta = {
+    description = "Merge signatures of two functions with Advanced Python Hackery";
+    homepage = "https://github.com/Kwpolska/merge_args";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ matrixman ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 075037751fe6..8c7ad84e3e90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9104,6 +9104,8 @@ self: super: with self; {
 
   merge3 = callPackage ../development/python-modules/merge3 { };
 
+  merge-args = callPackage ../development/python-modules/merge-args { };
+
   mergecal = callPackage ../development/python-modules/mergecal { };
 
   mergedb = callPackage ../development/python-modules/mergedb { };
