From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pythonPackages.inventree: init at 0.19.0
Date: Fri, 17 Apr 2026 02:49:39 +0000
Message-ID: <510770.patch.0078fbb89d6d@nixpkgs.nixlore.dev>
In-Reply-To: <510770@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770/commits/0078fbb89d6d850f0292a621b80cc019e29ad65d
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inventree/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/inventree/default.nix

diff --git a/pkgs/development/python-modules/inventree/default.nix b/pkgs/development/python-modules/inventree/default.nix
new file mode 100644
index 000000000000..3c0479bd2127
--- /dev/null
+++ b/pkgs/development/python-modules/inventree/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  requests,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "inventree";
+  version = "0.19.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+
+    hash = "sha256-ZAm8UfsFqNSRpcwDD0hsQEDILO+8If+9UjH8+M00tAQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    urllib3
+  ];
+
+  meta = {
+    changelog = "https://github.com/inventree/inventree-python/releases/tag/${finalAttrs.version}";
+    description = "API for accessing an inventree instance";
+    homepage = "https://github.com/inventree/inventree-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chordtoll ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41a8d3b7efc8..9887108fe93b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7621,6 +7621,8 @@ self: super: with self; {
 
   into-dbus-python = callPackage ../development/python-modules/into-dbus-python { };
 
+  inventree = callPackage ../development/python-modules/inventree { };
+
   invisible-watermark = callPackage ../development/python-modules/invisible-watermark { };
 
   invocations = callPackage ../development/python-modules/invocations { };
