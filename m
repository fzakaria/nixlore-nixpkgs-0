From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{3,4}.pkgs.lorarf: init at 1.4.0
Date: Sun, 15 Feb 2026 21:53:46 +0000
Message-ID: <490840.patch.76808bee372a@nixpkgs.nixlore.dev>
In-Reply-To: <490840@nixpkgs.nixlore.dev>
References: <490840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490840/commits/76808bee372a13d4b51397903461868fad0ffa37
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lorarf/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/lorarf/default.nix

diff --git a/pkgs/development/python-modules/lorarf/default.nix b/pkgs/development/python-modules/lorarf/default.nix
new file mode 100644
index 000000000000..904f42c848d4
--- /dev/null
+++ b/pkgs/development/python-modules/lorarf/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  spidev,
+  rpi-lgpio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "LoRaRF";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chandrawi";
+    repo = "LoRaRF-Python";
+    rev = finalAttrs.version;
+    hash = "sha256-BdUpq0vwrhmg79sjTOEHen8hQRpcw34WlblXrlK3RWs=";
+  };
+
+  preBuild = ''
+    rm -rf dist/
+    substituteInPlace setup.cfg --replace-fail RPi.GPIO rpi-lgpio
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    spidev
+    rpi-lgpio
+  ];
+
+  # Tests do a platform check which requires running on a Raspberry Pi
+  doCheck = false;
+
+  meta = {
+    description = "Python library used for basic transmitting and receiving data using LoRa modem";
+    homepage = "https://github.com/chandrawi/LoRaRF-Python";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      robertjakub
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9dfbe1dff97..695e3dd5169b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9174,6 +9174,8 @@ self: super: with self; {
 
   loqedapi = callPackage ../development/python-modules/loqedapi { };
 
+  lorarf = callPackage ../development/python-modules/lorarf { };
+
   loro = callPackage ../development/python-modules/loro { };
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
