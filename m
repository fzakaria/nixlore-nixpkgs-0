From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.trame-components: init at version 2.5.0
Date: Thu, 30 Jul 2026 11:53:03 +0000
Message-ID: <547377.patch.47982f0f08e4@nixpkgs.nixlore.dev>
In-Reply-To: <547377@nixpkgs.nixlore.dev>
References: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377/commits/47982f0f08e42a45042f839c384732248c37646f
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trame-components/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-components/default.nix

diff --git a/pkgs/development/python-modules/trame-components/default.nix b/pkgs/development/python-modules/trame-components/default.nix
new file mode 100644
index 000000000000..eb996c13bafa
--- /dev/null
+++ b/pkgs/development/python-modules/trame-components/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  trame-client,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "trame-components";
+  version = "2.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kitware";
+    repo = "trame-components";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qn3HMVEXPp0H7nqtIbHopT10ZYXf/zB0y++gX+MykOo=";
+  };
+
+  pyproject = true;
+  build-system = [
+    setuptools
+  ];
+  propagatedBuildInputs = [
+    trame-client
+  ];
+
+  pythonImportsCheck = [
+    "trame_components.module"
+    "trame_components.widgets"
+  ];
+
+  meta = {
+    description = "Core widgets for trame";
+    homepage = "https://github.com/kitware/trame-components";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f921fe76ddb..1f40549cf267 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20589,6 +20589,8 @@ self: super: with self; {
 
   trame-common = callPackage ../development/python-modules/trame-common { };
 
+  trame-components = callPackage ../development/python-modules/trame-components { };
+
   trame-server = callPackage ../development/python-modules/trame-server { };
 
   trame-vtk = callPackage ../development/python-modules/trame-vtk { };
