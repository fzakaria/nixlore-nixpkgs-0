From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/43] bluetooth_battery: migrate to by-name
Date: Mon, 11 May 2026 22:15:31 +0000
Message-ID: <519173.patch.0560fa870618@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/0560fa8706182f6a2f0b9ef91702b7850b2eeaf3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/bluetooth_battery/default.nix        | 36 -------------------
 pkgs/by-name/bl/bluetooth_battery/package.nix | 35 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 35 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/misc/bluetooth_battery/default.nix
 create mode 100644 pkgs/by-name/bl/bluetooth_battery/package.nix

diff --git a/pkgs/applications/misc/bluetooth_battery/default.nix b/pkgs/applications/misc/bluetooth_battery/default.nix
deleted file mode 100644
index ae694f30f8f5..000000000000
--- a/pkgs/applications/misc/bluetooth_battery/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  pybluez,
-}:
-
-buildPythonApplication (finalAttrs: {
-  pname = "bluetooth_battery";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "TheWeirdDev";
-    repo = "Bluetooth_Headset_Battery_Level";
-    rev = "v${finalAttrs.version}";
-    sha256 = "067qfxh228cy1x95bnjp88dx4k00ajj7ay7fz5vr1gkj2yfa203s";
-  };
-
-  propagatedBuildInputs = [ pybluez ];
-
-  pyproject = false;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp $src/bluetooth_battery.py $out/bin/bluetooth_battery
-  '';
-
-  meta = {
-    description = "Fetch the battery charge level of some Bluetooth headsets";
-    mainProgram = "bluetooth_battery";
-    homepage = "https://github.com/TheWeirdDev/Bluetooth_Headset_Battery_Level";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ cheriimoya ];
-  };
-})
diff --git a/pkgs/by-name/bl/bluetooth_battery/package.nix b/pkgs/by-name/bl/bluetooth_battery/package.nix
new file mode 100644
index 000000000000..9e9839f741e2
--- /dev/null
+++ b/pkgs/by-name/bl/bluetooth_battery/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "bluetooth_battery";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "TheWeirdDev";
+    repo = "Bluetooth_Headset_Battery_Level";
+    rev = "v${finalAttrs.version}";
+    sha256 = "067qfxh228cy1x95bnjp88dx4k00ajj7ay7fz5vr1gkj2yfa203s";
+  };
+
+  propagatedBuildInputs = [ python3Packages.pybluez ];
+
+  pyproject = false;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/bluetooth_battery.py $out/bin/bluetooth_battery
+  '';
+
+  meta = {
+    description = "Fetch the battery charge level of some Bluetooth headsets";
+    mainProgram = "bluetooth_battery";
+    homepage = "https://github.com/TheWeirdDev/Bluetooth_Headset_Battery_Level";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cheriimoya ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6354d997cef4..2b1ca817fdc9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2056,8 +2056,6 @@ with pkgs;
 
   blacken-docs = with python3Packages; toPythonApplication blacken-docs;
 
-  bluetooth_battery = python3Packages.callPackage ../applications/misc/bluetooth_battery { };
-
   calyx-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
     provider = "calyx";
   };
