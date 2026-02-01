From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.trame-vuetify: init at 3.2.5
Date: Sun, 01 Feb 2026 22:45:35 +0000
Message-ID: <486070.patch.16e068a8abbf@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/16e068a8abbf3bdb7bb95de18d48247d01efe36f
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-vuetify/default.nix  | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-vuetify/default.nix

diff --git a/pkgs/development/python-modules/trame-vuetify/default.nix b/pkgs/development/python-modules/trame-vuetify/default.nix
new file mode 100644
index 000000000000..f1bdd205cc12
--- /dev/null
+++ b/pkgs/development/python-modules/trame-vuetify/default.nix
@@ -0,0 +1,53 @@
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
+  trame-client,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-vuetify";
+  version = "3.2.5";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_vuetify";
+    hash = "sha256-rsGMWB7vDutBpkvFDlL0hn6kB3fwAsB5oKknpz+Z/E0=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ trame-client ];
+
+  postPatch = ''
+    # Ensure PEP 420 namespace package layout (split across trame-* packages)
+    find trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_vuetify"
+    "trame_vuetify.module"
+    "trame_vuetify.ui"
+    "trame_vuetify.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vuetify widgets for trame";
+    homepage = "https://github.com/Kitware/trame-vuetify";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba2202075294..d7f3eb9b35de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21422,6 +21422,8 @@ self: super: with self; {
 
   trame-server = callPackage ../development/python-modules/trame-server { };
 
+  trame-vuetify = callPackage ../development/python-modules/trame-vuetify { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
