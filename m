From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raspberrypi-armstubs: migrate to by-name
Date: Tue, 03 Mar 2026 22:47:03 +0000
Message-ID: <496369.patch.862602434e3d@nixpkgs.nixlore.dev>
In-Reply-To: <496369@nixpkgs.nixlore.dev>
References: <496369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496369/commits/862602434e3d64246d2926fe02e3fdb74fb5e7e9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ra/raspberrypi-armstubs/package.nix       | 67 +++++++++++++++++++
 .../linux/firmware/raspberrypi/armstubs.nix   | 67 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/ra/raspberrypi-armstubs/package.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix

diff --git a/pkgs/by-name/ra/raspberrypi-armstubs/package.nix b/pkgs/by-name/ra/raspberrypi-armstubs/package.nix
new file mode 100644
index 000000000000..f1e8e8e465f7
--- /dev/null
+++ b/pkgs/by-name/ra/raspberrypi-armstubs/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+let
+  inherit (lib) optionals;
+in
+stdenv.mkDerivation {
+  pname = "raspberrypi-armstubs";
+  version = "unstable-2022-07-11";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "tools";
+    rev = "439b6198a9b340de5998dd14a26a0d9d38a6bcac";
+    hash = "sha512-KMHgj73eXHT++IE8DbCsFeJ87ngc9R3XxMUJy4Z3s4/MtMeB9zblADHkyJqz9oyeugeJTrDtuVETPBRo7M4Y8A==";
+  };
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-march=armv8-a+crc"
+  ];
+
+  preConfigure = ''
+    cd armstubs
+  '';
+
+  makeFlags = [
+    "CC8=${stdenv.cc.targetPrefix}cc"
+    "LD8=${stdenv.cc.targetPrefix}ld"
+    "OBJCOPY8=${stdenv.cc.targetPrefix}objcopy"
+    "OBJDUMP8=${stdenv.cc.targetPrefix}objdump"
+    "CC7=${stdenv.cc.targetPrefix}cc"
+    "LD7=${stdenv.cc.targetPrefix}ld"
+    "OBJCOPY7=${stdenv.cc.targetPrefix}objcopy"
+    "OBJDUMP7=${stdenv.cc.targetPrefix}objdump"
+  ]
+  ++ optionals (stdenv.hostPlatform.isAarch64) [
+    "armstub8.bin"
+    "armstub8-gic.bin"
+  ]
+  ++ optionals (stdenv.hostPlatform.isAarch32) [
+    "armstub7.bin"
+    "armstub8-32.bin"
+    "armstub8-32-gic.bin"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -vp $out/
+    cp -v *.bin $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Firmware related ARM stubs for the Raspberry Pi";
+    homepage = "https://github.com/raspberrypi/tools";
+    license = lib.licenses.bsd3;
+    platforms = [
+      "armv6l-linux"
+      "armv7l-linux"
+      "aarch64-linux"
+    ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix b/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix
deleted file mode 100644
index f1e8e8e465f7..000000000000
--- a/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-let
-  inherit (lib) optionals;
-in
-stdenv.mkDerivation {
-  pname = "raspberrypi-armstubs";
-  version = "unstable-2022-07-11";
-
-  src = fetchFromGitHub {
-    owner = "raspberrypi";
-    repo = "tools";
-    rev = "439b6198a9b340de5998dd14a26a0d9d38a6bcac";
-    hash = "sha512-KMHgj73eXHT++IE8DbCsFeJ87ngc9R3XxMUJy4Z3s4/MtMeB9zblADHkyJqz9oyeugeJTrDtuVETPBRo7M4Y8A==";
-  };
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-march=armv8-a+crc"
-  ];
-
-  preConfigure = ''
-    cd armstubs
-  '';
-
-  makeFlags = [
-    "CC8=${stdenv.cc.targetPrefix}cc"
-    "LD8=${stdenv.cc.targetPrefix}ld"
-    "OBJCOPY8=${stdenv.cc.targetPrefix}objcopy"
-    "OBJDUMP8=${stdenv.cc.targetPrefix}objdump"
-    "CC7=${stdenv.cc.targetPrefix}cc"
-    "LD7=${stdenv.cc.targetPrefix}ld"
-    "OBJCOPY7=${stdenv.cc.targetPrefix}objcopy"
-    "OBJDUMP7=${stdenv.cc.targetPrefix}objdump"
-  ]
-  ++ optionals (stdenv.hostPlatform.isAarch64) [
-    "armstub8.bin"
-    "armstub8-gic.bin"
-  ]
-  ++ optionals (stdenv.hostPlatform.isAarch32) [
-    "armstub7.bin"
-    "armstub8-32.bin"
-    "armstub8-32-gic.bin"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -vp $out/
-    cp -v *.bin $out/
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Firmware related ARM stubs for the Raspberry Pi";
-    homepage = "https://github.com/raspberrypi/tools";
-    license = lib.licenses.bsd3;
-    platforms = [
-      "armv6l-linux"
-      "armv7l-linux"
-      "aarch64-linux"
-    ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50fcdecb120c..dcc3c0de0849 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8851,8 +8851,6 @@ with pkgs;
     }
   );
 
-  raspberrypi-armstubs = callPackage ../os-specific/linux/firmware/raspberrypi/armstubs.nix { };
-
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
 
   sgx-sdk = callPackage ../os-specific/linux/sgx/sdk {
