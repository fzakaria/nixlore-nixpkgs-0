From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Sat, 05 Dec 2026 17:06:12 +0000
Message-ID: <598026.patch.dd3f038a40d3@nixpkgs.nixlore.dev>
In-Reply-To: <598026@nixpkgs.nixlore.dev>
References: <598026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598026/commits/dd3f038a40d355ad66f09a0244e0158e04fc4ac6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-tss/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/tp/tpm2-tss/package.nix b/pkgs/by-name/tp/tpm2-tss/package.nix
index b395466b65a6..51cd30901b42 100644
--- a/pkgs/by-name/tp/tpm2-tss/package.nix
+++ b/pkgs/by-name/tp/tpm2-tss/package.nix
@@ -18,6 +18,7 @@
   which,
   libuuid,
   libtpms,
+  testers,
 }:
 let
   # Avoid a circular dependency on Linux systems (systemd depends on tpm2-tss,
@@ -160,6 +161,10 @@ stdenv.mkDerivation (finalAttrs: {
   # before we could run tests, so we make turn checkPhase into installCheckPhase
   installCheckTarget = "check";
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "OSS implementation of the TCG TPM2 Software Stack (TSS2)";
     homepage = "https://github.com/tpm2-software/tpm2-tss";
@@ -169,5 +174,24 @@ stdenv.mkDerivation (finalAttrs: {
       baloo
       scottstephens
     ];
+    pkgConfigModules = [
+      "tss2-esys"
+      "tss2-fapi"
+      "tss2-mu"
+      "tss2-policy"
+      "tss2-rc"
+      "tss2-sys"
+      "tss2-tctildr"
+      "tss2-tcti-cmd"
+      "tss2-tcti-device"
+      "tss2-tcti-i2c-helper"
+      "tss2-tcti-libtpms"
+      "tss2-tcti-mssim"
+      "tss2-tcti-null"
+      "tss2-tcti-pcap"
+      "tss2-tcti-spidev"
+      "tss2-tcti-spi-helper"
+      "tss2-tcti-swtpm"
+    ];
   };
 })
