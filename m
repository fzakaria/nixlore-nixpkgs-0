From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.trame-vtk: init at version 2.11.8
Date: Thu, 30 Jul 2026 11:53:02 +0000
Message-ID: <547377.patch.d3ddd660c433@nixpkgs.nixlore.dev>
In-Reply-To: <547377@nixpkgs.nixlore.dev>
References: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377/commits/d3ddd660c4332a701108cef98d6137fe9b242f50
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-vtk/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-vtk/default.nix

diff --git a/pkgs/development/python-modules/trame-vtk/default.nix b/pkgs/development/python-modules/trame-vtk/default.nix
new file mode 100644
index 000000000000..a4a6eb7fbab2
--- /dev/null
+++ b/pkgs/development/python-modules/trame-vtk/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  hatchling,
+  trame-client,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "trame-vtk";
+  version = "2.11.8";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kitware";
+    repo = "trame-vtk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cNBHQS1nakRnFDbFLMwVEUzQj4zipY/z/5awuObMJJM=";
+  };
+
+  pyproject = true;
+  build-system = [
+    hatchling
+  ];
+  propagatedBuildInputs = [
+    trame-client
+  ];
+
+  pythonImportsCheck = [
+    "trame_vtk.modules"
+    "trame_vtk.tools"
+    "trame_vtk.widgets"
+    "trame.modules"
+    "trame.tools"
+    "trame.widgets"
+  ];
+
+  meta = {
+    description = "VTK/ParaView widgets for trame";
+    homepage = "https://github.com/kitware/trame-vtk";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.bsd3;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b96b92cac19a..9f921fe76ddb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20591,6 +20591,8 @@ self: super: with self; {
 
   trame-server = callPackage ../development/python-modules/trame-server { };
 
+  trame-vtk = callPackage ../development/python-modules/trame-vtk { };
+
   trame-vuetify = callPackage ../development/python-modules/trame-vuetify { };
 
   trampoline = callPackage ../development/python-modules/trampoline { };
