From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/38] bluetooth_battery: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:38 +0000
Message-ID: <532002.patch.54a2faff09a3@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/54a2faff09a366678c8e9f315e79eccf7aed370a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a63cf1c6a418fc461f038df91a9e86b877e82e68)
---
 .../misc/bluetooth_battery/default.nix        | 35 -------------------
 pkgs/by-name/bl/bluetooth_battery/package.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/misc/bluetooth_battery/default.nix
 create mode 100644 pkgs/by-name/bl/bluetooth_battery/package.nix

diff --git a/pkgs/applications/misc/bluetooth_battery/default.nix b/pkgs/applications/misc/bluetooth_battery/default.nix
deleted file mode 100644
index afae33d6616a..000000000000
--- a/pkgs/applications/misc/bluetooth_battery/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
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
-  propagatedBuildInputs = with python3Packages; [ pybluez ];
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
index 000000000000..afae33d6616a
--- /dev/null
+++ b/pkgs/by-name/bl/bluetooth_battery/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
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
+  propagatedBuildInputs = with python3Packages; [ pybluez ];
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
index d79050a0d7db..1d589e120f6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2002,8 +2002,6 @@ with pkgs;
 
   blacken-docs = with python3Packages; toPythonApplication blacken-docs;
 
-  bluetooth_battery = callPackage ../applications/misc/bluetooth_battery { };
-
   calyx-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
     provider = "calyx";
   };
