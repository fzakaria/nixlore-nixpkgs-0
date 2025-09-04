From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildArmTrustedFirmware: add override functionality for backward-compat
Date: Thu, 04 Sep 2025 07:31:04 +0000
Message-ID: <440077.patch.cd6cc4f755e4@nixpkgs.nixlore.dev>
In-Reply-To: <440077@nixpkgs.nixlore.dev>
References: <440077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440077/commits/cd6cc4f755e444c707402b4b461174e6987d3b67
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just to allow for backward-compatibility of existing
buildArmTrustedFirmware derivations. The downside of the original
implementation was that you could not update `prevAttrs`, since
`overrideAttrs` was not being used. This shim essentially provides the
same functionality since it calls overrideAttrs without referencing
`prevAttrs`, and thus it blindly overrides the derivation attrs.
---
 .../arm-trusted-firmware/build-arm-trusted-firmware.nix    | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix b/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix
index bb831127d018..81e885b11723 100644
--- a/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix
+++ b/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix
@@ -119,6 +119,13 @@ lib.extendMkDerivation {
       # breaks secondary CPU bringup on at least RK3588, maybe others
       env.NIX_CFLAGS_COMPILE = "-fomit-frame-pointer";
 
+      # TODO: remove this passthru function after some time to allow for soft-deprecation
+      passthru.override =
+        overrideArgs:
+        lib.warn "Using override with buildArmTrustedFirmware is no longer supported, please use overrideAttrs instead" (
+          finalAttrs.finalPackage.overrideAttrs overrideArgs
+        );
+
       meta = {
         homepage = "https://github.com/ARM-software/arm-trusted-firmware";
         description = "Reference implementation of secure world software for ARMv8-A";
