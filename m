From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python31{3,4}.pkgs.rpi-lgpio: init at 0.6
Date: Sun, 15 Feb 2026 18:51:44 +0000
Message-ID: <490783.patch.ba50481881b4@nixpkgs.nixlore.dev>
In-Reply-To: <490783@nixpkgs.nixlore.dev>
References: <490783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490783/commits/ba50481881b4f301f0f4decd5778e98c930f148d
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rpi-lgpio/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/rpi-lgpio/default.nix

diff --git a/pkgs/development/python-modules/rpi-lgpio/default.nix b/pkgs/development/python-modules/rpi-lgpio/default.nix
new file mode 100644
index 000000000000..3c0c832fce3d
--- /dev/null
+++ b/pkgs/development/python-modules/rpi-lgpio/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  lgpio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rpi-lgpio";
+  version = "0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "waveform80";
+    repo = "rpi-lgpio";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-Fmj03O4nWsu02uXhT67KyIN/OvDSiJrx91HhgyldJmk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    lgpio
+  ];
+
+  # Tests do a platform check which requires running on a Raspberry Pi
+  doCheck = false;
+
+  meta = {
+    description = "Python module to control the GPIO on a Raspberry Pi";
+    homepage = "https://github.com/waveform80/rpi-lgpio";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      robertjakub
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2af888ba5d1d..db21088f58ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16761,6 +16761,8 @@ self: super: with self; {
 
   rpi-gpio = callPackage ../development/python-modules/rpi-gpio { };
 
+  rpi-lgpio = callPackage ../development/python-modules/rpi-lgpio { };
+
   rplcd = callPackage ../development/python-modules/rplcd { };
 
   rply = callPackage ../development/python-modules/rply { };
