From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyflic-ble: init at 0.2.6
Date: Tue, 17 Nov 2026 04:21:39 +0000
Message-ID: <589313.patch.9431b1fd2412@nixpkgs.nixlore.dev>
In-Reply-To: <589313@nixpkgs.nixlore.dev>
References: <589313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589313/commits/9431b1fd2412adc7e334327b97fe91557c2db0da
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflic-ble/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyflic-ble/default.nix

diff --git a/pkgs/development/python-modules/pyflic-ble/default.nix b/pkgs/development/python-modules/pyflic-ble/default.nix
new file mode 100644
index 000000000000..25b2ebdc2925
--- /dev/null
+++ b/pkgs/development/python-modules/pyflic-ble/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  bleak,
+  bleak-retry-connector,
+  cryptography,
+  pyprojectVersionPatchHook,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyflic-ble";
+  version = "0.2.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "50ButtonsEach";
+    repo = "pyflic-ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AMQ0vSGCl7d/unYSK6y+Xn6ZfYaKXU+dKD0yipvWyF4=";
+  };
+
+  # The release tag contains stale version metadata.
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+    cryptography
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyflic_ble" ];
+
+  meta = {
+    description = "Python library for Flic smart button BLE communication";
+    homepage = "https://github.com/50ButtonsEach/pyflic-ble";
+    changelog = "https://github.com/50ButtonsEach/pyflic-ble/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..d70edc46bd9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15250,6 +15250,8 @@ self: super: with self; {
 
   pyflic = callPackage ../development/python-modules/pyflic { };
 
+  pyflic-ble = callPackage ../development/python-modules/pyflic-ble { };
+
   pyflipper = callPackage ../development/python-modules/pyflipper { };
 
   pyfluidsynth = callPackage ../development/python-modules/pyfluidsynth { };
