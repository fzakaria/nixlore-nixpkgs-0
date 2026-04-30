From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: disable deprecated CRYPTO_USER_API
Date: Thu, 30 Apr 2026 12:37:54 +0000
Message-ID: <515048.patch.3cc63e60dc5d@nixpkgs.nixlore.dev>
In-Reply-To: <515048@nixpkgs.nixlore.dev>
References: <515048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515048/commits/3cc63e60dc5d0e938a6469d2ca36da710aef67c7
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index b2370b662913..9b95d6d1869f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -849,6 +849,13 @@ let
       CRYPTO_DRBG_HASH = yes;
       CRYPTO_DRBG_CTR = yes;
 
+      # Deprecated because it has a large attack surface and seen as a mistake.
+      # https://lore.kernel.org/all/20260430011544.31823-1-ebiggers@kernel.org/
+      # "If you're in charge of the configuration for a Linux kernel, I strongly
+      # recommend disabling all CONFIG_CRYPTO_USER_API_* kconfig options"
+      # https://news.ycombinator.com/item?id=47956312
+      CRYPTO_USER_API = no;
+
       # Enable KFENCE
       # See: https://docs.kernel.org/dev-tools/kfence.html
       KFENCE = whenAtLeast "5.12" yes;
