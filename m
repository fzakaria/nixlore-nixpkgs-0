From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hailo8-firmware: init at 4.24.0
Date: Mon, 16 Nov 2026 02:16:53 +0000
Message-ID: <588853.patch.c82b3d8cc8e2@nixpkgs.nixlore.dev>
In-Reply-To: <588853@nixpkgs.nixlore.dev>
References: <588853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588853/commits/c82b3d8cc8e2c7e48d745a275d9bc9c2163bd49d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hailo8-firmware/package.nix | 40 +++++++++++++++++++++
 pkgs/os-specific/linux/hailo8/default.nix   | 13 ++++---
 2 files changed, 49 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ha/hailo8-firmware/package.nix

diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
new file mode 100644
index 000000000000..8765cef7df16
--- /dev/null
+++ b/pkgs/by-name/ha/hailo8-firmware/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  linuxPackages,
+  ...
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hailo8-firmware";
+  inherit (linuxPackages.hailo8) version;
+
+  src = fetchurl {
+    url = "https://hailo-hailort.s3.eu-west-2.amazonaws.com/Hailo8/${finalAttrs.version}/FW/hailo8_fw.${finalAttrs.version}.bin";
+    hash = "sha256-Pr6yCZh7sOSENTviN3TTiTkI3oQGkBbE43NhyHHYQzo=";
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/firmware
+    cp -a $src $out/lib/firmware/hailo8_fw.bin
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Hailo 8 AI Accelerator firmware";
+    downloadPage = "https://github.com/hailo-ai/hailort-drivers/blob/hailo8/download_firmware.sh";
+    # https://github.com/hailo-ai/hailort/blob/master/hailort/hailo_firmware_eula
+    license = lib.licenses.unfreeRedistributable;
+    inherit (linuxPackages.hailo8.meta) maintainers;
+  };
+})
diff --git a/pkgs/os-specific/linux/hailo8/default.nix b/pkgs/os-specific/linux/hailo8/default.nix
index 9298b00366ac..1c341e37fb2d 100644
--- a/pkgs/os-specific/linux/hailo8/default.nix
+++ b/pkgs/os-specific/linux/hailo8/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   nix-update-script,
+  hailo8-firmware,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,10 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-
-  passthru.updateScript = nix-update-script {
-     # 4.x versions track hailo8, later versions track newer hardware
-    extraArgs = [ "--version-regex '^4\\..*$'" ];
+  passthru = {
+    updateScript = nix-update-script {
+      # 4.x versions track hailo8, later versions track newer hardware
+      extraArgs = [ "--version-regex '^4\\..*$'" ];
+    };
+    tests = {
+      inherit hailo8-firmware;
+    };
   };
 
   __structuredAttrs = true;
