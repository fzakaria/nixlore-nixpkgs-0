From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] linux/common-config: enable integrity subsystem signature support
Date: Wed, 07 Oct 2026 05:17:15 +0000
Message-ID: <571181.patch.6a85ccbcccdc@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/6a85ccbcccdc4594d725b908d39ff971fab4e62b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 99f180a49cb4..e6eb79408135 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -873,6 +873,13 @@ let
 
       IMA = yes;
 
+      INTEGRITY_SIGNATURE = yes;
+      INTEGRITY_ASYMMETRIC_KEYS = yes;
+      INTEGRITY_PLATFORM_KEYRING = yes;
+      INTEGRITY_MACHINE_KEYRING = whenAtLeast "6.4" yes;
+      INTEGRITY_CA_MACHINE_KEYRING = whenAtLeast "6.4" yes;
+      INTEGRITY_CA_MACHINE_KEYRING_MAX = whenAtLeast "6.4" yes;
+
       # provides a register of persistent per-UID keyrings, useful for encrypting storage pools in stratis
       PERSISTENT_KEYRINGS = yes;
       # enable temporary caching of the last request_key() result
