From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/11]_linux/common-config:_reserve_space_for_built?= =?utf-8?q?=E2=80=90in_certificates?=
Date: Wed, 07 Oct 2026 05:17:17 +0000
Message-ID: <571181.patch.7c55b2624c16@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/7c55b2624c16e92875800b510c35661f98b78c9d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 13b2e0c637f2..d025cbb9c4a3 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -864,6 +864,12 @@ let
       CRYPTO_ECDSA = yes;
       CRYPTO_MLDSA = whenAtLeast "7.0" yes;
 
+      # Reserve enough space for 12000 single‐module certificates.
+      # Current `allmodconfig` builds produce in the region of ~7500 to
+      # ~9000 in‐tree modules, so this should be sufficient margin.
+      SYSTEM_EXTRA_CERTIFICATE = yes;
+      SYSTEM_EXTRA_CERTIFICATE_SIZE = freeform (toString (12000 * 260));
+
       SECONDARY_TRUSTED_KEYRING = yes;
       SYSTEM_BLACKLIST_KEYRING = yes;
 
