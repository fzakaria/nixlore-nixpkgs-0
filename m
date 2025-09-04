From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildArmTrustedFirmware: use finalAttrs for custom drv args
Date: Thu, 04 Sep 2025 07:31:03 +0000
Message-ID: <440077.patch.7b2a9773b56b@nixpkgs.nixlore.dev>
In-Reply-To: <440077@nixpkgs.nixlore.dev>
References: <440077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440077/commits/7b2a9773b56ba692194c15ea7d5fb9c9661c0b07
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that the build of the derivation references the final,
correct values for all custom ATF parameters.
---
 .../build-arm-trusted-firmware.nix            | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix b/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix
index 7abff55f986d..bb831127d018 100644
--- a/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix
+++ b/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix
@@ -34,10 +34,19 @@ lib.extendMkDerivation {
     # delete hdcp.bin if either: the platform is thought to
     # not need it or unfreeIncludeHDCPBlob is false
     let
-      deleteHDCPBlobBeforeBuild = !platformCanUseHDCPBlob || !unfreeIncludeHDCPBlob;
+      deleteHDCPBlobBeforeBuild = !finalAttrs.platformCanUseHDCPBlob || !unfreeIncludeHDCPBlob;
     in
     {
-      pname = "arm-trusted-firmware${lib.optionalString (platform != null) "-${platform}"}";
+      inherit
+        filesToInstall
+        installDir
+        platform
+        platformCanUseHDCPBlob
+        ;
+
+      pname = "arm-trusted-firmware${
+        lib.optionalString (finalAttrs.platform != null) "-${finalAttrs.platform}"
+      }";
       version = args.version or "2.13.0";
 
       src =
@@ -88,7 +97,7 @@ lib.extendMkDerivation {
         # Passing OpenSSL path according to docs/design/trusted-board-boot-build.rst
         "OPENSSL_DIR=${openssl}"
       ]
-      ++ (lib.optional (platform != null) "PLAT=${platform}")
+      ++ (lib.optional (finalAttrs.platform != null) "PLAT=${finalAttrs.platform}")
       ++ args.makeFlags or [ ]
       ++ (lib.warnIf (args ? extraMakeFlags)
         "buildArmTrustedFirmware now accepts `makeFlags`, please switch from using `extraMakeFlags` to `makeFlags`"
@@ -98,8 +107,8 @@ lib.extendMkDerivation {
       installPhase = ''
         runHook preInstall
 
-        mkdir -p ${installDir}
-        cp ${lib.concatStringsSep " " filesToInstall} ${installDir}
+        mkdir -p ${finalAttrs.installDir}
+        cp ${lib.concatStringsSep " " finalAttrs.filesToInstall} ${installDir}
 
         runHook postInstall
       '';
