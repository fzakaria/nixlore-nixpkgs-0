From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] error-helper: init at 1.5
Date: Wed, 01 Apr 2026 23:35:45 +0000
Message-ID: <505852.patch.7ec39c1e781e@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852/commits/7ec39c1e781eb8735d083538556ed0c55c64c380
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/error-helper/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/error-helper/default.nix

diff --git a/pkgs/development/python-modules/error-helper/default.nix b/pkgs/development/python-modules/error-helper/default.nix
new file mode 100644
index 000000000000..24e818cc45cc
--- /dev/null
+++ b/pkgs/development/python-modules/error-helper/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  hatchling,
+}:
+buildPythonPackage rec {
+  pname = "error-helper";
+  version = "1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "error_helper";
+    inherit version;
+    hash = "sha256-7kbzGmidsZzhoE5p9Ddjn6oDc+HUzkN02ykS0e0JodY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "error_helper" ];
+
+  meta = {
+    description = "Minimalistic python module which helps you print colorful messages for CLI tools";
+    homepage = "https://github.com/30350n/error_helper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2909d408f6d6..636237c7ad55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5078,6 +5078,8 @@ self: super: with self; {
 
   eradicate = callPackage ../development/python-modules/eradicate { };
 
+  error-helper = callPackage ../development/python-modules/error-helper { };
+
   es-client = callPackage ../development/python-modules/es-client { };
 
   escapism = callPackage ../development/python-modules/escapism { };
