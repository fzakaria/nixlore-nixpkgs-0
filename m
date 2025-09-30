From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.giturlparse: init at 0.12.0
Date: Tue, 30 Sep 2025 10:44:21 +0000
Message-ID: <447446.patch.808884d8ce28@nixpkgs.nixlore.dev>
In-Reply-To: <447446@nixpkgs.nixlore.dev>
References: <447446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447446/commits/808884d8ce28dcf44b22dee53c457385543f92bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72fd01a97dc99a394e1502c98209b252da499ef4)
---
 .../python-modules/giturlparse/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/giturlparse/default.nix

diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
new file mode 100644
index 000000000000..6dfd53352672
--- /dev/null
+++ b/pkgs/development/python-modules/giturlparse/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  unittestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "giturlparse";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nephila";
+    repo = "giturlparse";
+    tag = version;
+    hash = "sha256-VqlsqMLwOtaciBWXphmFAMwtfkWBBNaL1Sdcc8Ltq7k=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "giturlparse" ];
+
+  meta = {
+    description = "Parse & rewrite git urls (supports GitHub, Bitbucket, Assembla ...)";
+    homepage = "https://github.com/nephila/giturlparse";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99414795d377..4017e0b73098 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5670,6 +5670,8 @@ self: super: with self; {
 
   gitpython = callPackage ../development/python-modules/gitpython { };
 
+  giturlparse = callPackage ../development/python-modules/giturlparse { };
+
   glad = callPackage ../development/python-modules/glad { };
 
   glad2 = callPackage ../development/python-modules/glad2 { };
