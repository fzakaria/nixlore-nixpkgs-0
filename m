From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel/common-config: enable CUSE by default
Date: Sat, 28 Nov 2026 16:33:30 +0000
Message-ID: <594625.patch.50122b54016a@nixpkgs.nixlore.dev>
In-Reply-To: <594625@nixpkgs.nixlore.dev>
References: <594625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594625/commits/50122b54016a51254c50da885dbf260f37e55156
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUSE is FUSE but with character devices, it's a bit obscure but
exploited by steve, a system wide jobserver developed by the Gentoo
project.

As our kernel config usually want to cater to "reasonably common"
usecases, a system wide jobserver seems one of those.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 72fddabdbd60..0284ebe8d551 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1284,6 +1284,7 @@ let
         # This is unsupported on x86 due to a custom decompression mechanism.
         EFI_ZBOOT = lib.mkIf stdenv.hostPlatform.isAarch64 yes;
 
+        CUSE = yes; # used by steve, a system wide jobserver
         CGROUPS = yes; # used by systemd
         FHANDLE = yes; # used by systemd
         SECCOMP = yes; # used by systemd >= 231
