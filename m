From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/tpm2: check the p11-kit module registration
Date: Sat, 08 Aug 2026 23:55:17 +0000
Message-ID: <550647.patch.07f0083d2ef8@nixpkgs.nixlore.dev>
In-Reply-To: <550647@nixpkgs.nixlore.dev>
References: <550647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550647/commits/07f0083d2ef8ff5e50ba62276370c05093579599
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tpm2/tpm2-abrmd.nix | 11 +++++++++++
 nixos/tests/tpm2/tpm2-tpmrm.nix | 11 +++++++++++
 2 files changed, 22 insertions(+)

diff --git a/nixos/tests/tpm2/tpm2-abrmd.nix b/nixos/tests/tpm2/tpm2-abrmd.nix
index f0d28d932756..718b4bda523e 100644
--- a/nixos/tests/tpm2/tpm2-abrmd.nix
+++ b/nixos/tests/tpm2/tpm2-abrmd.nix
@@ -32,6 +32,8 @@
       environment.systemPackages = [
         pkgs.tpm2-tools
         pkgs.openssl
+        pkgs.p11-kit
+        pkgs.opensc
       ];
     };
 
@@ -39,6 +41,15 @@
     machine.start()
     machine.wait_for_unit("multi-user.target")
 
+    with subtest("p11-kit discovers the tpm2_pkcs11 module"):
+        machine.succeed("p11-kit list-modules | grep 'library-description: TPM2.0 Cryptoki'")
+
+    with subtest("TPM2 token is reachable through the p11-kit proxy"):
+        machine.succeed(
+            "pkcs11-tool --module ${lib.getLib pkgs.p11-kit}/lib/p11-kit-proxy.so --list-slots"
+            " | grep 'token state'"
+        )
+
     with subtest("/dev/tpmrm0 has correct ownership"):
         machine.succeed('[ `stat -c "%U" /dev/tpmrm0` = "tss" ]')
         machine.succeed('[ `stat -c "%G" /dev/tpmrm0` = "tss" ]')
diff --git a/nixos/tests/tpm2/tpm2-tpmrm.nix b/nixos/tests/tpm2/tpm2-tpmrm.nix
index 3f777c7c2ba3..7b6013b89dad 100644
--- a/nixos/tests/tpm2/tpm2-tpmrm.nix
+++ b/nixos/tests/tpm2/tpm2-tpmrm.nix
@@ -30,6 +30,8 @@
       environment.systemPackages = [
         pkgs.tpm2-tools
         pkgs.openssl
+        pkgs.p11-kit
+        pkgs.opensc
       ];
     };
 
@@ -37,6 +39,15 @@
     machine.start()
     machine.wait_for_unit("multi-user.target")
 
+    with subtest("p11-kit discovers the tpm2_pkcs11 module"):
+        machine.succeed("p11-kit list-modules | grep 'library-description: TPM2.0 Cryptoki'")
+
+    with subtest("TPM2 token is reachable through the p11-kit proxy"):
+        machine.succeed(
+            "pkcs11-tool --module ${lib.getLib pkgs.p11-kit}/lib/p11-kit-proxy.so --list-slots"
+            " | grep 'token state'"
+        )
+
     with subtest("/dev/tpmrm0 has correct ownership"):
         machine.succeed('[ `stat -c "%U" /dev/tpmrm0` = "root" ]')
         machine.succeed('[ `stat -c "%G" /dev/tpmrm0` = "tss" ]')
