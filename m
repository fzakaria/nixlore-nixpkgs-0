From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hailo8-firmware: init at 4.24.0
Date: Fri, 20 Nov 2026 23:59:19 +0000
Message-ID: <591081.patch.3adf87da3035@nixpkgs.nixlore.dev>
In-Reply-To: <591081@nixpkgs.nixlore.dev>
References: <591081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591081/commits/3adf87da30353ceaf9e1c02422d78f74e50bdd51
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hailo8-firmware/package.nix | 42 +++++++++++++++++++++
 pkgs/os-specific/linux/hailo8/default.nix   | 13 +++++--
 2 files changed, 51 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ha/hailo8-firmware/package.nix

diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
new file mode 100644
index 000000000000..ef12f345d5a7
--- /dev/null
+++ b/pkgs/by-name/ha/hailo8-firmware/package.nix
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
+  strictDeps = true;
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
index f4a8b5438a2d..63cd1a430262 100644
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
