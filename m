From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyflic-ble: init at 0.2.6
Date: Tue, 17 Nov 2026 04:19:34 +0000
Message-ID: <589311.patch.ba5713ef60db@nixpkgs.nixlore.dev>
In-Reply-To: <589311@nixpkgs.nixlore.dev>
References: <589311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589311/commits/ba5713ef60db50781391e07fb90f8bb7d4b76dc1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflic-ble/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyflic-ble/default.nix

diff --git a/pkgs/development/python-modules/pyflic-ble/default.nix b/pkgs/development/python-modules/pyflic-ble/default.nix
new file mode 100644
index 000000000000..c915522071c5
--- /dev/null
+++ b/pkgs/development/python-modules/pyflic-ble/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  bleak,
+  bleak-retry-connector,
+  cryptography,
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
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.2.5"' 'version = "${finalAttrs.version}"'
+  '';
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
