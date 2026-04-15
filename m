From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytanque: init at 0.2.1
Date: Wed, 15 Apr 2026 08:40:52 +0000
Message-ID: <510223.patch.ccab07fb6f80@nixpkgs.nixlore.dev>
In-Reply-To: <510223@nixpkgs.nixlore.dev>
References: <510223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510223/commits/ccab07fb6f8051922ed7e834968b4e1bbac5779a
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytanque/default.nix       | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytanque/default.nix

diff --git a/pkgs/development/python-modules/pytanque/default.nix b/pkgs/development/python-modules/pytanque/default.nix
new file mode 100644
index 000000000000..6f35c942d759
--- /dev/null
+++ b/pkgs/development/python-modules/pytanque/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytanque";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LLM4Rocq";
+    repo = "pytanque";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XTWm7ngtf+aFJds0Gj6OZ3Pskk+3cVLK5/p4EMIAH+4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  # Tests require a running Rocq Petanque server
+  doCheck = false;
+
+  pythonImportsCheck = [ "pytanque" ];
+
+  meta = {
+    description = "Python client for the Rocq Petanque interaction protocol";
+    homepage = "https://github.com/LLM4Rocq/pytanque";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ remix7531 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46a8625b989f..3bb4b7944b52 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15206,6 +15206,8 @@ self: super: with self; {
 
   pytankerkoenig = callPackage ../development/python-modules/pytankerkoenig { };
 
+  pytanque = callPackage ../development/python-modules/pytanque { };
+
   pytap2 = callPackage ../development/python-modules/pytap2 { };
 
   pytapo = callPackage ../development/python-modules/pytapo { };
