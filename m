From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymitsubishi: init at 0.1.7
Date: Thu, 31 Jul 2025 14:55:07 +0000
Message-ID: <429868.patch.94ec2250d701@nixpkgs.nixlore.dev>
In-Reply-To: <429868@nixpkgs.nixlore.dev>
References: <429868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429868/commits/94ec2250d70160c28d0928959deada7f6e9689df
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymitsubishi/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymitsubishi/default.nix

diff --git a/pkgs/development/python-modules/pymitsubishi/default.nix b/pkgs/development/python-modules/pymitsubishi/default.nix
new file mode 100644
index 000000000000..fc553fe5461e
--- /dev/null
+++ b/pkgs/development/python-modules/pymitsubishi/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pycryptodome,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pymitsubishi";
+  version = "0.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pymitsubishi";
+    repo = "pymitsubishi";
+    tag = "v${version}";
+    hash = "sha256-tEmhllXvUwiJG1q7MyBrHPVVxzcZYgzTHzD8jnqfXvA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    pycryptodome
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pymitsubishi" ];
+
+  meta = {
+    description = "A Python library for controlling and monitoring Mitsubishi MAC-577IF-2E air conditioners";
+    homepage = "https://github.com/pymitsubishi/pymitsubishi";
+    changelog = "https://github.com/pymitsubishi/pymitsubishi/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ uvnikita ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 284c00c4b83a..05e3dad67f7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13256,6 +13256,8 @@ self: super: with self; {
 
   pymilvus = callPackage ../development/python-modules/pymilvus { };
 
+  pymitsubishi = callPackage ../development/python-modules/pymitsubishi { };
+
   pymitv = callPackage ../development/python-modules/pymitv { };
 
   pymodbus = callPackage ../development/python-modules/pymodbus { };
