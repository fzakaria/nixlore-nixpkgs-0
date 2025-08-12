From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.merge-args: init at 0.1.5
Date: Tue, 12 Aug 2025 17:16:19 +0000
Message-ID: <433142.patch.2cf26053204f@nixpkgs.nixlore.dev>
In-Reply-To: <433142@nixpkgs.nixlore.dev>
References: <433142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433142/commits/2cf26053204f02918923e621f50155c5088add7f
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
index 4323b94b5762..9428da7c19f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15712,6 +15712,12 @@
     githubId = 155603;
     name = "Maren van Otterdijk";
   };
+  matrixman = {
+    name = "Matt Rixman";
+    email = "nixpkgs@matt.rixman.org";
+    github = "MatrixManAtYrService";
+    githubId = 5834582;
+  };
   matrss = {
     name = "Matthias Riße";
     email = "matthias.risze@t-online.de";
diff --git a/pkgs/development/python-modules/merge-args/default.nix b/pkgs/development/python-modules/merge-args/default.nix
new file mode 100644
index 000000000000..281ff622d6d9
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
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d15cfca161bb..77ef165b80d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9090,6 +9090,8 @@ self: super: with self; {
 
   mercurial = toPythonModule (pkgs.mercurial.override { python3Packages = self; });
 
+  merge-args = callPackage ../development/python-modules/merge-args { };
+
   merge3 = callPackage ../development/python-modules/merge3 { };
 
   mergecal = callPackage ../development/python-modules/mergecal { };
