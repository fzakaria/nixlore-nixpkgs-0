From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.trame-client: init at 3.13.2
Date: Sun, 01 Feb 2026 22:45:31 +0000
Message-ID: <486070.patch.09480ec28899@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/09480ec28899efd75d3b22564529faea2b71d5b8
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-client/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-client/default.nix

diff --git a/pkgs/development/python-modules/trame-client/default.nix b/pkgs/development/python-modules/trame-client/default.nix
new file mode 100644
index 000000000000..99c3974a81e2
--- /dev/null
+++ b/pkgs/development/python-modules/trame-client/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+  wheel,
+
+  # dependencies
+  trame-common,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-client";
+  version = "3.13.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_client";
+    hash = "sha256-9ICQOOeD9uLe3rt3IVn2/MUB6FQGiIVNYmJlfbh/mgI=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ trame-common ];
+
+  postPatch = ''
+    find trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_client"
+    "trame_client.encoders"
+    "trame_client.module"
+    "trame_client.resources"
+    "trame_client.ui"
+    "trame_client.utils"
+    "trame_client.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Internal client of trame";
+    homepage = "https://github.com/Kitware/trame-client";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 700642e92813..13f7a8c36f05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21412,6 +21412,8 @@ self: super: with self; {
 
   trakit = callPackage ../development/python-modules/trakit { };
 
+  trame-client = callPackage ../development/python-modules/trame-client { };
+
   trame-common = callPackage ../development/python-modules/trame-common { };
 
   trampoline = callPackage ../development/python-modules/trampoline { };
