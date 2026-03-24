From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.flake8-comprehensions: init at 3.17.0
Date: Tue, 24 Mar 2026 17:05:54 +0000
Message-ID: <503101.patch.d2b9123a7333@nixpkgs.nixlore.dev>
In-Reply-To: <503101@nixpkgs.nixlore.dev>
References: <503101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503101/commits/d2b9123a73334a51cb7f40e7ad14a0272a065c9c
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-comprehensions/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-comprehensions/default.nix

diff --git a/pkgs/development/python-modules/flake8-comprehensions/default.nix b/pkgs/development/python-modules/flake8-comprehensions/default.nix
new file mode 100644
index 000000000000..5ca987afd507
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-comprehensions/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  flake8,
+  pytestCheckHook,
+  pytest-flake8-path,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flake8-comprehensions";
+  version = "3.17.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = "flake8-comprehensions";
+    tag = finalAttrs.version;
+    hash = "sha256-czSMAUO+dOC3WNQi/P8duu/wlNtiPlRpI65VZ8wOfSc=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [ flake8 ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-flake8-path
+  ];
+  pythonImportsCheck = [ "flake8_comprehensions" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "flake8 plugin to help you write better list/set/dict comprehensions";
+    homepage = "https://github.com/adamchainz/flake8-comprehensions";
+    changelog = "https://github.com/adamchainz/flake8-comprehensions/blob/${finalAttrs.version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ winter ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45d5f22c0d06..286cb3f777a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5579,6 +5579,8 @@ self: super: with self; {
 
   flake8-class-newline = callPackage ../development/python-modules/flake8-class-newline { };
 
+  flake8-comprehensions = callPackage ../development/python-modules/flake8-comprehensions { };
+
   flake8-debugger = callPackage ../development/python-modules/flake8-debugger { };
 
   flake8-deprecated = callPackage ../development/python-modules/flake8-deprecated { };
