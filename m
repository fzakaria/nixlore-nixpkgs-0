From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.jetpytools: init at 1.4.0
Date: Fri, 02 Aug 2024 19:11:40 +0000
Message-ID: <331833.patch.3a47cdbd0f3d@nixpkgs.nixlore.dev>
In-Reply-To: <331833@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833/commits/3a47cdbd0f3da7db1bdbfffb51efdcf2325c0a48
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jetpytools/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/jetpytools/default.nix

diff --git a/pkgs/development/python-modules/jetpytools/default.nix b/pkgs/development/python-modules/jetpytools/default.nix
new file mode 100644
index 000000000000..6130e1cfdc0b
--- /dev/null
+++ b/pkgs/development/python-modules/jetpytools/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  pytestCheckHook,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "jetpytools";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Jaded-Encoding-Thaumaturgy";
+    repo = "jetpytools";
+    tag = "v${version}";
+    hash = "sha256-U/MtqQRFPYJPUr+f6VKlvjulSsiY2gHBuMg3IcbbEQE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "jetpytools" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "RgTools and related functions";
+    homepage = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-pyplugin";
+    changelog = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-pyplugin/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db966ff2b84e..dbf174272337 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7167,6 +7167,8 @@ self: super: with self; {
 
   jenkinsapi = callPackage ../development/python-modules/jenkinsapi { };
 
+  jetpytools = callPackage ../development/python-modules/jetpytools { };
+
   jfx-bridge = callPackage ../development/python-modules/jfx-bridge { };
 
   jh2 = callPackage ../development/python-modules/jh2 { };
