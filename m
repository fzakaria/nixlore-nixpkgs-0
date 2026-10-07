From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] linux/common-config: increase kernel log buffer size to 1 MiB
Date: Wed, 07 Oct 2026 05:17:18 +0000
Message-ID: <571181.patch.64b544341cde@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/64b544341cdeb5c1792b90c2158b65d368690eca
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index d025cbb9c4a3..02d28d4d69b4 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1165,6 +1165,11 @@ let
         useZstd = stdenv.buildPlatform.is64bit;
       in
       {
+        # Increase the default kernel log buffer size to 1 MiB. This
+        # prevents it from filling up with lines about loading X.509
+        # certificates when using single‐module certificates.
+        LOG_BUF_SHIFT = freeform "20";
+
         # The default target assumes uncompressed on RISC-V.
         KERNEL_UNCOMPRESSED = lib.mkIf stdenv.hostPlatform.isRiscV yes;
 
