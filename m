From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.luma-core: init at 2.5.1
Date: Sat, 02 Aug 2025 21:07:20 +0000
Message-ID: <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
In-Reply-To: <430477@nixpkgs.nixlore.dev>
References: <430477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430477/commits/8b9255a3e0855786533cea95d1a1d85b690e67a2
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/luma-core/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/luma-core/default.nix

diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
new file mode 100644
index 000000000000..ee22a148c061
--- /dev/null
+++ b/pkgs/development/python-modules/luma-core/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pillow,
+  smbus2,
+  pyftdi,
+  cbor2,
+  rpi-gpio,
+  spidev,
+}:
+buildPythonPackage rec {
+  pname = "luma-core";
+  version = "2.5.1";
+
+  src = fetchPypi {
+    pname = "luma_core";
+    inherit version;
+    hash = "sha256-m4j76GiYnsRHfiEP4pk+d0p0Jdfeg3iBQQn5i+MsplM=";
+  };
+
+  build-system = [ setuptools ];
+  pyproject = true;
+
+  dependencies = [
+    pillow
+    smbus2
+    cbor2
+  ]
+  ++ optional-dependencies.complete;
+
+  optional-dependencies = {
+    gpio = [ rpi-gpio ];
+    spi = [ spidev ];
+    ftdi = [ pyftdi ];
+    complete = with optional-dependencies; gpio ++ spi ++ ftdi;
+  };
+
+  meta = {
+    description = "Pillow-compatible drawing canvas library for SBCs";
+    longDescription = ''
+      A component library providing a Pillow-compatible drawing canvas,
+      and other functionality to support drawing primitives and text-rendering
+      capabilities for small displays on the Raspberry Pi and other single
+      board computers.
+    '';
+    homepage = "https://luma-core.readthedocs.io/";
+    changelog = "https://github.com/rm-hull/luma.core/blob/${version}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eymeric ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e5e4e2af05d..073593ac93c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8693,6 +8693,8 @@ self: super: with self; {
 
   luhn = callPackage ../development/python-modules/luhn { };
 
+  luma-core = callPackage ../development/python-modules/luma-core { };
+
   luna-soc = callPackage ../development/python-modules/luna-soc { };
 
   luna-usb = callPackage ../development/python-modules/luna-usb { };
