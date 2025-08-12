From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.merge-args: init at 0.1.5
Date: Tue, 12 Aug 2025 17:20:32 +0000
Message-ID: <433144.patch.7f8c7d1e57df@nixpkgs.nixlore.dev>
In-Reply-To: <433144@nixpkgs.nixlore.dev>
References: <433144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433144/commits/7f8c7d1e57dff65721ee01ad87a2140d120efb17
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/merge-args/default.nix     | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/merge-args/default.nix

diff --git a/pkgs/development/python-modules/merge-args/default.nix b/pkgs/development/python-modules/merge-args/default.nix
new file mode 100644
index 000000000000..d6ab78a93987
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
+    maintainers = with lib.maintainers; [ ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d15cfca161bb..a876036a6a65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9092,6 +9092,8 @@ self: super: with self; {
 
   merge3 = callPackage ../development/python-modules/merge3 { };
 
+  merge-args = callPackage ../development/python-modules/merge-args { };
+
   mergecal = callPackage ../development/python-modules/mergecal { };
 
   mergedb = callPackage ../development/python-modules/mergedb { };
