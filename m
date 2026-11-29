From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel/common-config: switch `CONFIG_CUSE` to a module
Date: Sun, 29 Nov 2026 11:30:00 +0000
Message-ID: <594991.patch.c34ffc71a7bb@nixpkgs.nixlore.dev>
In-Reply-To: <594991@nixpkgs.nixlore.dev>
References: <594991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594991/commits/c34ffc71a7bbc25d22452184d577589a18e5fc5a
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `CONFIG_CUSE` was set to `=y`, it would fail because it has a
dependency on `CONFIG_FUSE_FS` but that would be set to `=m`, causing
the `configfile` sub-attribute derivation to fail. Better to just
switch `CONFIG_CUSE` to a module.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0284ebe8d551..28234dc605b5 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1284,7 +1284,7 @@ let
         # This is unsupported on x86 due to a custom decompression mechanism.
         EFI_ZBOOT = lib.mkIf stdenv.hostPlatform.isAarch64 yes;
 
-        CUSE = yes; # used by steve, a system wide jobserver
+        CUSE = module; # used by steve, a system wide jobserver
         CGROUPS = yes; # used by systemd
         FHANDLE = yes; # used by systemd
         SECCOMP = yes; # used by systemd >= 231
