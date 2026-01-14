From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.probed: init at 0.0.11
Date: Wed, 14 Jan 2026 11:52:47 +0000
Message-ID: <480017.patch.aaf1151b649d@nixpkgs.nixlore.dev>
In-Reply-To: <480017@nixpkgs.nixlore.dev>
References: <480017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480017/commits/aaf1151b649d7756ce48800462e3f88d13b77b3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to check data collections

https://github.com/pyrustic/probed
---
 .../python-modules/probed/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/probed/default.nix

diff --git a/pkgs/development/python-modules/probed/default.nix b/pkgs/development/python-modules/probed/default.nix
new file mode 100644
index 000000000000..7cebcf8be184
--- /dev/null
+++ b/pkgs/development/python-modules/probed/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "probed";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-LaTMF1pNbXsbqp/LMT9NTWHYYfNr1Su15AB+UXBwAzw=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "probed" ];
+
+  #- Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Module to check data collections";
+    homepage = "https://github.com/pyrustic/probed";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c50e473ad5c5..9fc4be0d0f55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12543,6 +12543,8 @@ self: super: with self; {
 
   prison = callPackage ../development/python-modules/prison { };
 
+  probed = callPackage ../development/python-modules/probed { };
+
   process-tests = callPackage ../development/python-modules/process-tests { };
 
   procmon-parser = callPackage ../development/python-modules/procmon-parser { };
