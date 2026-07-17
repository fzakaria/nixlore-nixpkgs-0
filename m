From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.appconfigpy: init at 2.0.1
Date: Fri, 17 Jul 2026 10:48:34 +0000
Message-ID: <542909.patch.6077e0e9fed2@nixpkgs.nixlore.dev>
In-Reply-To: <542909@nixpkgs.nixlore.dev>
References: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909/commits/6077e0e9fed267ee6346ef2abf7fe6138a2ebd5b
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode <opencode/deepseek-v4-flash-free>
---
 .../python-modules/appconfigpy/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/appconfigpy/default.nix

diff --git a/pkgs/development/python-modules/appconfigpy/default.nix b/pkgs/development/python-modules/appconfigpy/default.nix
new file mode 100644
index 000000000000..43759c98dd8d
--- /dev/null
+++ b/pkgs/development/python-modules/appconfigpy/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  loguru,
+}:
+
+buildPythonPackage rec {
+  pname = "appconfigpy";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thombashi";
+    repo = "appconfigpy";
+    tag = "v${version}";
+    hash = "sha256-qXnS5NOILWvmGhTzOOBcLivhs7Y9vY72xinr3l7MZHA=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    logging = [ loguru ];
+  };
+
+  pythonImportsCheck = [ "appconfigpy" ];
+
+  meta = {
+    description = "Python library to manage configuration files";
+    homepage = "https://github.com/thombashi/appconfigpy";
+    changelog = "https://github.com/thombashi/appconfigpy/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4321bb8f2c94..6c11af8254eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1267,6 +1267,8 @@ self: super: with self; {
 
   app-model = callPackage ../development/python-modules/app-model { };
 
+  appconfigpy = callPackage ../development/python-modules/appconfigpy { };
+
   appdirs = callPackage ../development/python-modules/appdirs { };
 
   appimage = callPackage ../development/python-modules/appimage { };
