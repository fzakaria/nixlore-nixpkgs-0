From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.standard-uu: init at 3.13.0
Date: Thu, 27 Nov 2025 20:51:01 +0000
Message-ID: <465735.patch.712181ed29f8@nixpkgs.nixlore.dev>
In-Reply-To: <465735@nixpkgs.nixlore.dev>
References: <465735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465735/commits/712181ed29f818bd3b8224f27fc6ebfa1c2b2f8d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/standard-uu/default.nix    | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-uu/default.nix

diff --git a/pkgs/development/python-modules/standard-uu/default.nix b/pkgs/development/python-modules/standard-uu/default.nix
new file mode 100644
index 000000000000..03d78e984da4
--- /dev/null
+++ b/pkgs/development/python-modules/standard-uu/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "standard-uu";
+  version = "3.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "python-deadlib";
+    tag = "v${version}";
+    hash = "sha256-vhGFTd1yXL4Frqli5D1GwOatwByDjvcP8sxgkdu6Jqg=";
+  };
+
+  sourceRoot = "${src.name}/uu";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "uu" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Standard library sndhdr redistribution";
+    homepage = "https://github.com/youknowone/python-deadlib/tree/main/uu";
+    license = lib.licenses.psfl;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ef277c2d54d..f27a614047d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17940,6 +17940,9 @@ self: super: with self; {
     else
       null;
 
+  standard-uu =
+    if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-uu { } else null;
+
   standardwebhooks = callPackage ../development/python-modules/standardwebhooks { };
 
   stanio = callPackage ../development/python-modules/stanio { };
