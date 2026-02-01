From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.trame-vtk: init at 2.11.15
Date: Sun, 01 Feb 2026 22:45:36 +0000
Message-ID: <486070.patch.51750957cc4a@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/51750957cc4a61a49be893c4d473431a75a47352
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-vtk/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-vtk/default.nix

diff --git a/pkgs/development/python-modules/trame-vtk/default.nix b/pkgs/development/python-modules/trame-vtk/default.nix
new file mode 100644
index 000000000000..f0f33884a842
--- /dev/null
+++ b/pkgs/development/python-modules/trame-vtk/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  trame-client,
+  vtk,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-vtk";
+  version = "2.11.15";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_vtk";
+    hash = "sha256-s1OG+FM0Y8J/otsZYW04q4yyjMhVATNgwfCMLTFOpxs=";
+  };
+
+  build-system = [ hatchling ];
+
+  propagatedBuildInputs = [
+    trame-client
+    vtk
+  ];
+
+  postPatch = ''
+    # Ensure PEP 420 namespace package layout (split across trame-* packages)
+    find src/trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_vtk"
+    "trame_vtk.modules"
+    "trame_vtk.tools"
+    "trame_vtk.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "VTK widgets for trame";
+    homepage = "https://github.com/Kitware/trame-vtk";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7f3eb9b35de..6fd3816b1c25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21422,6 +21422,8 @@ self: super: with self; {
 
   trame-server = callPackage ../development/python-modules/trame-server { };
 
+  trame-vtk = callPackage ../development/python-modules/trame-vtk { };
+
   trame-vuetify = callPackage ../development/python-modules/trame-vuetify { };
 
   trampoline = callPackage ../development/python-modules/trampoline { };
