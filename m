From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] hailo8-firmware: include firmware license
Date: Thu, 26 Nov 2026 08:31:37 +0000
Message-ID: <593490.patch.acce5ad36a97@nixpkgs.nixlore.dev>
In-Reply-To: <593490@nixpkgs.nixlore.dev>
References: <593490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593490/commits/acce5ad36a972b7b5cc2be412cdb661607410c7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21058e06a5b5a3653068931f788be66890d68046)
---
 pkgs/by-name/ha/hailo8-firmware/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
index 5dd283acbf46..b19b0f3c9a31 100644
--- a/pkgs/by-name/ha/hailo8-firmware/package.nix
+++ b/pkgs/by-name/ha/hailo8-firmware/package.nix
@@ -14,6 +14,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-Pr6yCZh7sOSENTviN3TTiTkI3oQGkBbE43NhyHHYQzo=";
   };
 
+  # Require review if a new firmware release changes the license text.
+  firmwareEula = fetchurl {
+    name = "hailo-firmware-eula-${finalAttrs.version}";
+    url = "https://raw.githubusercontent.com/hailo-ai/hailort/v${finalAttrs.version}/hailort/hailo_firmware_eula";
+    hash = "sha256-uaHLTHRuj7Eu1A3qQifuh5PCECrVNr5VqEE51JhMirg=";
+  };
+
   dontUnpack = true;
   dontBuild = true;
   dontFixup = true;
@@ -24,6 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm644 "$src" "$out/lib/firmware/hailo/hailo8_fw.bin"
+    install -Dm644 ${finalAttrs.firmwareEula} "$out/share/licenses/$pname/LICENSE"
 
     runHook postInstall
   '';
@@ -33,8 +41,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Hailo 8 AI Accelerator firmware";
     downloadPage = "https://github.com/hailo-ai/hailort-drivers/blob/hailo8/download_firmware.sh";
-    # https://github.com/hailo-ai/hailort/blob/master/hailort/hailo_firmware_eula
-    license = lib.licenses.unfreeRedistributable;
+    license = lib.licenses.mkLicense {
+      shortName = "hailoEula";
+      fullName = "Hailo Firmware EULA";
+      url = "https://github.com/hailo-ai/hailort/blob/v${finalAttrs.version}/hailort/hailo_firmware_eula";
+      free = false;
+      redistributable = true;
+    };
+    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];
     inherit (linuxPackages.hailo8.meta) maintainers;
   };
 })
