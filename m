From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bluezero: init at 0.9.1
Date: Tue, 09 Jun 2026 12:10:02 +0000
Message-ID: <529906.patch.5663fd3709be@nixpkgs.nixlore.dev>
In-Reply-To: <529906@nixpkgs.nixlore.dev>
References: <529906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529906/commits/5663fd3709be4482282358a237d640efb7510110
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bluezero/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/bluezero/default.nix

diff --git a/pkgs/development/python-modules/bluezero/default.nix b/pkgs/development/python-modules/bluezero/default.nix
new file mode 100644
index 000000000000..b301c40b3a7c
--- /dev/null
+++ b/pkgs/development/python-modules/bluezero/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pygobject3,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bluezero";
+  version = "0.9.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ukBaz";
+    repo = "python-bluezero";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H5760bPdA7NECiOWI7fLCxW3K7+c2L0Y3sa/E/krJJw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pygobject3
+  ];
+
+  pythonRelaxDeps = [ "pygobject" ];
+
+  pythonImportsCheck = [
+    "bluezero"
+  ];
+
+  # Most of the tests are failing due to a missing working dbus instance and bluetooth devices
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A simple Python interface to Bluez";
+    homepage = "https://github.com/ukBaz/python-bluezero";
+    changelog = "https://github.com/ukBaz/python-bluezero/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 984026690e5e..96a34a028234 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2212,6 +2212,8 @@ self: super: with self; {
     callPackage ../development/python-modules/bluetooth-sensor-state-data
       { };
 
+  bluezero = callPackage ../development/python-modules/bluezero { };
+
   blurhash = callPackage ../development/python-modules/blurhash { };
 
   blurhash-python = callPackage ../development/python-modules/blurhash-python { };
