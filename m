From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] linux/common-config: enable module signature verification support
Date: Wed, 07 Oct 2026 05:17:14 +0000
Message-ID: <571181.patch.0637caf3d357@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/0637caf3d357f8c89df1203951f761cb31a88f16
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not enforce module verification or sign modules by default;
it just enables optional support.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index f0fbaa099d35..99f180a49cb4 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -856,7 +856,17 @@ let
       # only when compiled as yes, TPM 2.0 will automatically seed the kernel RNG
       HW_RANDOM = yes;
 
-      MODULE_SIG = no; # r13y, generates a random key during build and bakes it in
+      MODULE_SIG = yes;
+      MODULE_SIG_ALL = no;
+      MODULE_SIG_KEY = freeform "";
+
+      # Support ECDSA and ML‐DSA module signatures.
+      CRYPTO_ECDSA = yes;
+      CRYPTO_MLDSA = whenAtLeast "7.0" yes;
+
+      SECONDARY_TRUSTED_KEYRING = yes;
+      SYSTEM_BLACKLIST_KEYRING = yes;
+
       # Depends on MODULE_SIG and only really helps when you sign your modules
       # and enforce signatures which we don't do by default.
       SECURITY_LOCKDOWN_LSM = no;
