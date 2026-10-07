From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] linux: drop obsolete AArch64 kept file
Date: Wed, 07 Oct 2026 01:38:25 +0000
Message-ID: <571141.patch.cd5b3241f5bb@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/cd5b3241f5bb23a7190bf7e47e3585ceb6958db9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been obsolete since 4.15; see upstream commit
[be0f272bfc83797f70d44faca86954df62e2bbc0].

[be0f272bfc83797f70d44faca86954df62e2bbc0]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=be0f272bfc83797f70d44faca86954df62e2bbc0>
---
 pkgs/os-specific/linux/kernel/build.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 42a7dcacae86..2f99a68e0da1 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -382,8 +382,8 @@ lib.makeOverridable (
       # from a `try-run` call from the Makefile
       rm -f $dev/lib/modules/${modDirVersion}/build/.[0-9]*.d
 
-      # Keep some extra files on some arches (powerpc, aarch64)
-      for f in arch/powerpc/lib/crtsavres.o arch/arm64/kernel/ftrace-mod.o; do
+      # Keep an extra file on powerpc
+      for f in arch/powerpc/lib/crtsavres.o; do
         if [ -f "$buildRoot/$f" ]; then
           mkdir -p "$(dirname $dev/lib/modules/${modDirVersion}/build/$f)"
           cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/$f
