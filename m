From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] linux: drop obsolete reproducibility workaround
Date: Wed, 07 Oct 2026 01:38:26 +0000
Message-ID: <571141.patch.e39ab317e1f1@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/e39ab317e1f16d81be6e348738449e97304383aa
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in 4.16 with [e847f6aaf68f6156a5e9b26afe1a7316b9ab697e],
as was observed for 4.20 in the [original PR].

[e847f6aaf68f6156a5e9b26afe1a7316b9ab697e]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=e847f6aaf68f6156a5e9b26afe1a7316b9ab697e>

[original PR]: <https://github.com/NixOS/nixpkgs/pull/57100>
---
 pkgs/os-specific/linux/kernel/build.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 2f99a68e0da1..61de3fb04060 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -378,10 +378,6 @@ lib.makeOverridable (
       cp $buildRoot/{.config,Module.symvers} $dev/lib/modules/${modDirVersion}/build
       make modules_prepare "''${makeFlags[@]}" O=$dev/lib/modules/${modDirVersion}/build
 
-      # For reproducibility, removes accidental leftovers from a `cc1` call
-      # from a `try-run` call from the Makefile
-      rm -f $dev/lib/modules/${modDirVersion}/build/.[0-9]*.d
-
       # Keep an extra file on powerpc
       for f in arch/powerpc/lib/crtsavres.o; do
         if [ -f "$buildRoot/$f" ]; then
