From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] quartus-prime-lite: support multi-part installers
Date: Mon, 19 Oct 2026 13:01:24 +0000
Message-ID: <575988.patch.bc578cb9cee9@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988/commits/bc578cb9cee92ff8371f154767029a1d6d06d4f4
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index df384c13ade4..0bd452feaf17 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -50,6 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
     ''))
     lib.concatLines
   ]
+  + lib.pipe finalAttrs.finalPackage.passthru.installerParts [
+    (lib.mapAttrsToList finalAttrs.finalPackage.passthru.download)
+    (map (installerPart: "ln -s ${installerPart} $TEMP/${installerPart.name}"))
+    lib.concatLines
+  ]
   + (
     let
       availableDevices = lib.pipe finalAttrs.finalPackage.passthru.deviceIds [
@@ -129,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
       "QuestaSetup-${finalAttrs.version}-linux.run" =
         "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
     };
+    installerParts = { };
     mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
     # Make it a bit easier to override the download URL schema.
     baseURL = "https://download.altera.com/akdlm/software/acdsinst";
