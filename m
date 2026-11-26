From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hailo1x-firmware: ship eula, clarify license
Date: Thu, 26 Nov 2026 09:19:57 +0000
Message-ID: <593510.patch.21247d6c3550@nixpkgs.nixlore.dev>
In-Reply-To: <593510@nixpkgs.nixlore.dev>
References: <593510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593510/commits/21247d6c35500eb8c1068b123bc35206367dd89a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07ba4c057ede4722d56515c91b6fe92ad3444011)
---
 pkgs/by-name/ha/hailo1x-firmware/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hailo1x-firmware/package.nix b/pkgs/by-name/ha/hailo1x-firmware/package.nix
index 33b33590e1e1..64b367ec92f7 100644
--- a/pkgs/by-name/ha/hailo1x-firmware/package.nix
+++ b/pkgs/by-name/ha/hailo1x-firmware/package.nix
@@ -15,6 +15,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-QZRSLHXEp9ziwa6+YcXYr/LzVLPd4HxGYRMIc5RTP8o=";
   };
 
+  firmwareEula = fetchurl {
+    name = "hailo-firmware-eula-${finalAttrs.version}";
+    url = "https://raw.githubusercontent.com/hailo-ai/hailort/v${finalAttrs.version}/hailort/hailo_firmware_eula";
+    hash = "sha256-uaHLTHRuj7Eu1A3qQifuh5PCECrVNr5VqEE51JhMirg=";
+  };
+
   dontUnpack = true; # flat directory structure
   dontBuild = true;
   dontFixup = true;
@@ -26,6 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p $out/lib/firmware/hailo/hailo10h
     tar -xzf $src -C $out/lib/firmware/hailo/hailo10h
+    install -Dm644 ${finalAttrs.firmwareEula} $out/share/licenses/$pname/LICENSE
 
     runHook postInstall
   '';
@@ -35,8 +42,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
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
     inherit (linuxPackages.hailo1x.meta) maintainers;
   };
 })
