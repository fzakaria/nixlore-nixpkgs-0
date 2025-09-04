From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nixos/tpm2: improve module options documentation
Date: Thu, 04 Sep 2025 21:31:14 +0000
Message-ID: <440251.patch.2b8e3c647e4f@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251/commits/2b8e3c647e4f5dbe79174fbfbb807d9671b915dd
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/tpm2.nix | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index c69f903923b7..f0d357d7b489 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -190,10 +190,18 @@ in
 
       tcti = lib.mkOption {
         description = ''
-          The TCTI interface which will be used.
+          The TCTI which will be used.
+
+          An empty string indicates no TCTI is specified by the FAPI config.
+
+          If not specified in the FAPI config it can be specified by environment
+          variable (TPM2TOOLS_TCTI, TPM2_PKCS11_TCTI, etc) or a TCTI will be chosen
+          by the FAPI library by searching for tabrmd, device, and mssim TCTIs in
+          that order.
         '';
         type = lib.types.str;
         default = "";
+        example = "device:/dev/tpmrm0";
       };
 
       systemPcrs = lib.mkOption {
@@ -214,7 +222,17 @@ in
 
       ekCertLess = lib.mkOption {
         description = ''
-          A switch to disable certificate verification.
+          A switch to disable Endorsement Key (EK) certificate verification.
+
+          A value of null indicates that the generated fapi config file does not
+          contain a ek_cert_less key. The effect of not having that key at all is
+          the same as setting its value to false.
+
+          A value of false means that the tss2 cli will not work if there is no
+          EK Cert installed, or if the installed EK Cert can't be validated.
+
+          A value of true means that the tss2 cli will work even if there's no EK
+          cert installed.
         '';
         type = lib.types.nullOr lib.types.bool;
         default = null;
@@ -223,6 +241,11 @@ in
       ekFingerprint = lib.mkOption {
         description = ''
           The fingerprint of the endorsement key.
+
+          A value of null means that you have chosen not to specify the expected
+          fingerprint of the EK. You can still have an endorsement key, it just
+          won't get checked to see if it's fingerprint matches a particular value
+          before being used.
         '';
         type = lib.types.nullOr lib.types.str;
         default = null;
