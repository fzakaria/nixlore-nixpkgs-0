From: "Walter McKelvie" <walt@mckelvie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_7_3, linux_testing: allow gcm(aes) via AF_ALG for iwd
Date: Fri, 06 Nov 2026 04:53:02 +0000
Message-ID: <583867.patch.170455a2ea8d@nixpkgs.nixlore.dev>
In-Reply-To: <583867@nixpkgs.nixlore.dev>
References: <583867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583867/commits/170455a2ea8d138079bfa50809f33d58ed225501
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 7.3 restricts AF_ALG to a hardcoded allowlist by default
(crypto.af_alg_restrict=1). The privileged allowlist lacks gcm(aes),
which iwd uses through ell's TLS implementation for the AES-GCM
cipher suites of EAP-TLS/TTLS/PEAP, so some WPA-Enterprise networks
such as eduroam fail to authenticate on 7.3 kernels.

Carry the fix until it reaches the 7.3.y stable series.

Fixes: https://github.com/NixOS/nixpkgs/issues/583203
Upstream: https://lore.kernel.org/linux-crypto/20261106043459.1169202-1-walt@mckelvie.org/
---
 .../linux/kernel/af-alg-allow-gcm-aes.patch   | 59 +++++++++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix     |  8 +++
 pkgs/top-level/linux-kernels.nix              |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/af-alg-allow-gcm-aes.patch

diff --git a/pkgs/os-specific/linux/kernel/af-alg-allow-gcm-aes.patch b/pkgs/os-specific/linux/kernel/af-alg-allow-gcm-aes.patch
new file mode 100644
index 000000000000..7bac220b0152
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/af-alg-allow-gcm-aes.patch
@@ -0,0 +1,59 @@
+From 1427f83f5c0c6a22e4f0055b71abbb3aafceba2e Mon Sep 17 00:00:00 2001
+From: Walter McKelvie <walt@mckelvie.org>
+Date: Thu, 5 Nov 2026 15:55:31 -0500
+Subject: [PATCH v2] crypto: algif_aead - Allow gcm(aes) for privileged users
+
+iwd depends on the AF_ALG algorithm "gcm(aes)", although iwd's own
+source never mentions "gcm(aes)" or L_AEAD_CIPHER_AES_GCM.  The
+dependency is indirect, through the TLS implementation in libell (ell)
+that iwd uses for EAP-TLS, EAP-TTLS and EAP-PEAP: iwd's
+src/eap-tls-common.c hands the EAP tunnel to l_tls_new().  In ell, the
+TLS 1.2 cipher suite table in ell/tls-suites.c uses
+L_AEAD_CIPHER_AES_GCM for the eight *_WITH_AES_{128,256}_GCM_* suites,
+ell/cipher.c maps that to the AF_ALG name "gcm(aes)", and
+tls_change_cipher_spec() in ell/tls.c instantiates it with
+l_aead_cipher_new().  Before offering a suite, ell checks that its AEAD
+could be bound on an AF_ALG socket (l_aead_cipher_is_supported()) and
+drops the suites whose bind() failed.
+
+With af_alg_restrict=1 the bind of "gcm(aes)" fails even for iwd, which
+holds CAP_NET_ADMIN, so the AES-GCM suites silently disappear from
+iwd's ClientHello and EAP authentication fails against RADIUS servers
+that only accept GCM suites (common for eduroam deployments).  This
+contradicts the intent of commit 2f204fe718f5 ("crypto: af_alg - Add
+af_alg_restrict sysctl, defaulting to 1"), which was to keep iwd
+working under the default restriction level; the iwd algorithm list it
+was based on evidently did not account for the algorithms used by
+ell's TLS code.
+
+Add "gcm(aes)" to the privileged part of the AEAD allowlist.  It is
+the only AEAD that iwd actually uses: ell's TLS code has no CCM or
+ChaCha20-Poly1305 suites, and no other ell or iwd code creates an AEAD
+cipher.  (ell does bind "ccm(aes)" once at startup, in
+init_supported() in ell/cipher.c, to probe which AEADs are available,
+but nothing uses it, so its allowlist comment is left as is.)
+
+Fixes: 2f204fe718f5 ("crypto: af_alg - Add af_alg_restrict sysctl, defaulting to 1")
+Link: https://github.com/NixOS/nixpkgs/issues/583203
+Cc: stable@vger.kernel.org
+Signed-off-by: Walter McKelvie <walt@mckelvie.org>
+Reviewed-by: Eric Biggers <ebiggers@kernel.org>
+---
+ crypto/algif_aead.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/crypto/algif_aead.c b/crypto/algif_aead.c
+index 5574e2d70539..a5c9e29b64be 100644
+--- a/crypto/algif_aead.c
++++ b/crypto/algif_aead.c
+@@ -36,6 +36,7 @@
+ 
+ static const struct af_alg_allowlist_entry aead_allowlist[] = {
+ 	{ "ccm(aes)" }, /* bluez */
++	{ "gcm(aes)" }, /* iwd */
+ 	{},
+ };
+ 
+-- 
+2.55.0
+
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index d2271a4a1e9f..6025a3defd16 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -41,4 +41,12 @@
       hash = "sha256-w6ZnvodW2kS3bqtZVvVN5qDt1Zc7fJvnywki3MBsER0=";
     };
   };
+
+  # Fix for iwd on Linux 7.3. Drop once it is in the 7.3.y stable series.
+  # https://github.com/NixOS/nixpkgs/issues/583203
+  # https://lore.kernel.org/linux-crypto/20261106043459.1169202-1-walt@mckelvie.org/
+  af_alg_allow_gcm_aes = {
+    name = "af-alg-allow-gcm-aes";
+    patch = ./af-alg-allow-gcm-aes.patch;
+  };
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a9a8f547c23e..c87b93e84fd8 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -85,6 +85,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.af_alg_allow_gcm_aes
           ];
         };
 
@@ -97,6 +98,7 @@ in
               kernelPatches = [
                 kernelPatches.bridge_stp_helper
                 kernelPatches.request_key_helper
+                kernelPatches.af_alg_allow_gcm_aes
               ];
             };
             latest = packageAliases.linux_latest.kernel;
