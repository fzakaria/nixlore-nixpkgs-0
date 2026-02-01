From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.trame-components: init at 2.5.0
Date: Sun, 01 Feb 2026 22:45:32 +0000
Message-ID: <486070.patch.d581c4e83fc9@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/d581c4e83fc95504d6809ee3700896204c24c4ef
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trame-components/default.nix              | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-components/default.nix

diff --git a/pkgs/development/python-modules/trame-components/default.nix b/pkgs/development/python-modules/trame-components/default.nix
new file mode 100644
index 000000000000..0e575ee7a076
--- /dev/null
+++ b/pkgs/development/python-modules/trame-components/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  trame-client,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-components";
+  version = "2.5.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame-components";
+    hash = "sha256-33odOHuYxd1xaZc3gE9SiJV8o3DrGmC75A6Jofn2KxI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ trame-client ];
+
+  postPatch = ''
+    find trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_components.module"
+    "trame_components.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Core widgets for trame";
+    homepage = "https://github.com/kitware/trame-components";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13f7a8c36f05..0438f429bcd9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21416,6 +21416,8 @@ self: super: with self; {
 
   trame-common = callPackage ../development/python-modules/trame-common { };
 
+  trame-components = callPackage ../development/python-modules/trame-components { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
