From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tpm2: documentation changes
Date: Sat, 11 Apr 2026 23:19:48 +0000
Message-ID: <509127.patch.d2c3dab4cf51@nixpkgs.nixlore.dev>
In-Reply-To: <509127@nixpkgs.nixlore.dev>
References: <509127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509127/commits/d2c3dab4cf51a33190991e65232290989ce0bd6b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the recommendation to use tpm2-abrmd, and adds an example
configuration that uses the Linux kernel TPM resource manager. Includes
information on the differences between the resource managers.
---
 nixos/modules/security/tpm2.md | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/tpm2.md b/nixos/modules/security/tpm2.md
index 4fff715ab039..28f894e770f2 100644
--- a/nixos/modules/security/tpm2.md
+++ b/nixos/modules/security/tpm2.md
@@ -59,6 +59,9 @@ So the raw tpm character device, the kernel RM, and `tabrmd` are all "TCTIs".
 The ESAPI library speaks the client side of the TCTI protocol, and can be connected to any server TCTI.
 All of the other libraries or programs that work with TPM all use ESAPI under the hood, and so a common characteristic among all these libraries is that you will find you need to configure them in some way as to which TCTI they should be talking to.
 
+A TPM-enabled system should choose to enable either the Linux kernel resource manager or the `tabrmd` resource manager. The tpm2-software group does not have absolute guidance on this, but the userspace resource manager supports an anti-contention feature known as session un-gapping but has not seen recent development.
+The kernel resource manager has seen more active development and is the resource manager of choice in immutable distributions such as Fedora Silverblue.
+
 #### Higher Level Interfaces {#module-security-tpm2-introduction-hli}
 
 As alluded to previously, there are a number of ways of speaking the client side TCTI that all amount to wrappers around ESAPI. They include:
@@ -73,6 +76,16 @@ As alluded to previously, there are a number of ways of speaking the client side
 
 A typical configuration is:
 ```
+security.tpm2 = {
+    enable = true;
+    pkcs11.enable = true;
+
+    tctiEnvironment.enable = true;
+}
+```
+
+Or to use the `tpm2-abrmd` resource manager:
+```
 security.tpm2 = {
     enable = true;
     abrmd.enable = true;
@@ -85,7 +98,6 @@ security.tpm2 = {
 `enable = true;` is required for any tpm functionality other than the raw character device and kernel resource manager to be available.
 
 `abrmd.enable = true;` causes the tpm2-abrmd program (the user-space resource manager) to run as a systemd service.
-Generally you want this because the user-space resource manager gets more frequent updates than the kernel-space RM, and there aren't any kernel RM features that are unavailable in the user-space RM.
 
 `pkcs11.enable = true;` makes the PKCS11 tool and libraries available in the system path.
 Generally you want this because it's unlikely to cause problems and it's required by one of the more common TPM use cases, which is protecting an ssh key using the TPM.
