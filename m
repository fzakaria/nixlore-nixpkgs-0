From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.st7789: init at 1.0.1
Date: Mon, 03 Aug 2026 08:56:43 +0000
Message-ID: <548729.patch.d5a6f2924ded@nixpkgs.nixlore.dev>
In-Reply-To: <548729@nixpkgs.nixlore.dev>
References: <548729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548729/commits/d5a6f2924ded6e1554c182c05b7c31408a57682c
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/st7789/default.nix         | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/st7789/default.nix

diff --git a/pkgs/development/python-modules/st7789/default.nix b/pkgs/development/python-modules/st7789/default.nix
new file mode 100644
index 000000000000..0b137a096e8b
--- /dev/null
+++ b/pkgs/development/python-modules/st7789/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  hatchling,
+  hatch-fancy-pypi-readme,
+  gpiod,
+  spidev,
+  numpy,
+  gpiodevice,
+}:
+
+buildPythonPackage rec {
+  pname = "st7789";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "st7789";
+    sha256 = "sha256-8gSYPRnTXiZlBFWsfim9eybUItRw8JOZRAP2347N3Bs=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    hatch-fancy-pypi-readme
+    gpiod
+    spidev
+    numpy
+    gpiodevice
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "st7789" ];
+
+  meta = {
+    homepage = "https://github.com/pimoroni/st7789-python";
+    description = "Python library to control an ST7789 240x240 1.3\" TFT LCD display.";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cktiel ];
+  };
+}
