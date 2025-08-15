From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux/common-config: eBPF JIT is also available on i386
Date: Fri, 15 Aug 2025 17:58:54 +0000
Message-ID: <434030.patch.7e4fc16ae2b1@nixpkgs.nixlore.dev>
In-Reply-To: <434030@nixpkgs.nixlore.dev>
References: <434030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434030/commits/7e4fc16ae2b1ba533c70de4c0b57f7ec06ee8fdc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been the case since Linux 4.18, so all Kernels in nixpkgs
should be fine:
https://github.com/torvalds/linux/commit/03f5781be2c7b7e728d724ac70ba10799cc710d7

Full platform support list:
https://github.com/torvalds/linux/blob/master/Documentation/admin-guide/sysctl/net.rst#bpf_jit_enable
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 6593b0d5e294..db70b55818fe 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -37,7 +37,7 @@ let
   whenPlatformHasEBPFJit = lib.mkIf (
     stdenv.hostPlatform.isAarch32
     || stdenv.hostPlatform.isAarch64
-    || stdenv.hostPlatform.isx86_64
+    || stdenv.hostPlatform.isx86
     || (stdenv.hostPlatform.isPower && stdenv.hostPlatform.is64bit)
     || (stdenv.hostPlatform.isMips && stdenv.hostPlatform.is64bit)
   );
