From: =?utf-8?q?Jaakko_Sir=C3=A9n?= <jaakko.s@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel/common-config: enable fs-verity and IPE LSM
Date: Sun, 04 Jan 2026 22:25:11 +0000
Message-ID: <476974.patch.15ac0a5b9b5c@nixpkgs.nixlore.dev>
In-Reply-To: <476974@nixpkgs.nixlore.dev>
References: <476974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476974/commits/15ac0a5b9b5c43ee28745544297bf9f662ca6432
X-GitHub-Login: Jaakkonen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable filesystem integrity verification features:

- FS_VERITY: Per-file Merkle tree integrity verification. Files with
  fs-verity enabled become immutable and are verified block-by-block
  on read. Zero overhead when not used. Already enabled by default
  in Fedora, Ubuntu, and Arch.

- FS_VERITY_BUILTIN_SIGNATURES: Allow verifying fs-verity signatures
  against keys in the kernel keyring.

- SECURITY_IPE: Integrity Policy Enforcement LSM (merged in 6.12).
  Allows enforcing policies based on file integrity properties like
  fs-verity measurements or dm-verity. Useful for verified boot and
  ensuring only integrity-verified files can be executed.

- IPE_PROP_FS_VERITY: Allow IPE to use fs-verity as a trust source.

- IPE_PROP_FS_VERITY_BUILTIN_SIG: Allow IPE to require signed fs-verity.

These features have no runtime impact unless explicitly used, but enable
important security use cases like immutable package stores (NixOS /nix/store)
and verified boot configurations.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index e1380b86a11f..7c1295740403 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -684,6 +684,8 @@ let
       TMPFS = yes;
       TMPFS_POSIX_ACL = yes;
       FS_ENCRYPTION = yes;
+      FS_VERITY = yes;
+      FS_VERITY_BUILTIN_SIGNATURES = yes;
 
       EXT2_FS_XATTR = yes;
       EXT2_FS_POSIX_ACL = yes;
@@ -796,6 +798,12 @@ let
       # This does not have any effect if a program does not support it
       SECURITY_LANDLOCK = whenAtLeast "5.13" yes;
 
+      # IPE (Integrity Policy Enforcement) - LSM that can enforce file integrity based on
+      # fs-verity measurements or dm-verity. Useful for verified boot and immutable /nix/store.
+      SECURITY_IPE = whenAtLeast "6.12" yes;
+      IPE_PROP_FS_VERITY = whenAtLeast "6.12" yes;
+      IPE_PROP_FS_VERITY_BUILTIN_SIG = whenAtLeast "6.12" yes;
+
       DEVKMEM = lib.mkIf (!stdenv.hostPlatform.isAarch64) (whenOlder "5.13" no); # Disable /dev/kmem
 
       USER_NS = yes; # Support for user namespaces
