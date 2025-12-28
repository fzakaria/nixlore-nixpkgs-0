From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/hardened: limit SECURITY_WRITABLE_HOOKS to 6.3 and older kernels
Date: Sun, 28 Dec 2025 03:59:42 +0000
Message-ID: <474719.patch.9d114360bff6@nixpkgs.nixlore.dev>
In-Reply-To: <474719@nixpkgs.nixlore.dev>
References: <474719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474719/commits/9d114360bff60d977e5d14a27bd0f09313be197b
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 6.4 dropped support for disabling SELinux at runtime [1]. The
SECURITY_WRITABLE_HOOKS config option was removed in this patch. Update
the hardened config to only disable this option on supported kernel
versions (6.3 and older).

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=f22f9aaf6c3d92ebd5ad9e67acc03afebaaeb289
---
 pkgs/os-specific/linux/kernel/hardened/config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/config.nix b/pkgs/os-specific/linux/kernel/hardened/config.nix
index df86a9e8e7bc..beebef90db38 100644
--- a/pkgs/os-specific/linux/kernel/hardened/config.nix
+++ b/pkgs/os-specific/linux/kernel/hardened/config.nix
@@ -29,7 +29,7 @@ assert (lib.versionAtLeast version "4.9");
   # We set SECURITY_WRITABLE_HOOKS n primarily for documentation purposes; the
   # config builder fails to detect that it has indeed been unset.
   SECURITY_SELINUX_DISABLE = whenOlder "6.4" no; # On 6.4: error: unused option: SECURITY_SELINUX_DISABLE
-  SECURITY_WRITABLE_HOOKS = option no;
+  SECURITY_WRITABLE_HOOKS = whenOlder "6.4" no;
 
   # Perform additional validation of commonly targeted structures.
   DEBUG_CREDENTIALS = whenOlder "6.6" yes;
