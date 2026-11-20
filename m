From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hailo1x-firmware: init at 5.5.0
Date: Fri, 20 Nov 2026 23:59:21 +0000
Message-ID: <591081.patch.52f716d61b9c@nixpkgs.nixlore.dev>
In-Reply-To: <591081@nixpkgs.nixlore.dev>
References: <591081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591081/commits/52f716d61b9c079d55933c87729b3aacc47d91a0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hailo1x-firmware/package.nix | 42 ++++++++++++++++++++
 pkgs/os-specific/linux/hailo1x/default.nix   |  8 +++-
 2 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ha/hailo1x-firmware/package.nix

diff --git a/pkgs/by-name/ha/hailo1x-firmware/package.nix b/pkgs/by-name/ha/hailo1x-firmware/package.nix
new file mode 100644
index 000000000000..33b33590e1e1
--- /dev/null
+++ b/pkgs/by-name/ha/hailo1x-firmware/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  linuxPackages,
+  ...
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hailo1x-firmware";
+  inherit (linuxPackages.hailo1x) version;
+
+  src = fetchurl {
+    url = "https://hailo-hailort.s3.eu-west-2.amazonaws.com/Hailo10H/${finalAttrs.version}/FW/hailo10h_fw.tar.gz";
+    hash = "sha256-QZRSLHXEp9ziwa6+YcXYr/LzVLPd4HxGYRMIc5RTP8o=";
+  };
+
+  dontUnpack = true; # flat directory structure
+  dontBuild = true;
+  dontFixup = true;
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/firmware/hailo/hailo10h
+    tar -xzf $src -C $out/lib/firmware/hailo/hailo10h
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
+    inherit (linuxPackages.hailo1x.meta) maintainers;
+  };
+})
diff --git a/pkgs/os-specific/linux/hailo1x/default.nix b/pkgs/os-specific/linux/hailo1x/default.nix
index c24b87cd1b15..e24bf115fe98 100644
--- a/pkgs/os-specific/linux/hailo1x/default.nix
+++ b/pkgs/os-specific/linux/hailo1x/default.nix
@@ -5,6 +5,7 @@
   kernel,
   kernelModuleMakeFlags,
   nix-update-script,
+  hailo1x-firmware,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
     "pcie"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit hailo1x-firmware;
+    };
+  };
 
   __structuredAttrs = true;
 
