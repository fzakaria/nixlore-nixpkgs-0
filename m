From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: fix build against Linux 7.2
Date: Sun, 23 Aug 2026 16:37:28 +0000
Message-ID: <554254.c5387103009@nixpkgs.nixlore.dev>
In-Reply-To: <554254@nixpkgs.nixlore.dev>
References: <554254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554254#issuecomment-5387103009
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ENA quick update ([amzn/amzn-drivers#383](https://github.com/amzn/amzn-drivers/issues/383)):
> 
> The ENA driver code is correctly guarded with `#ifdef CONFIG_PAGE_POOL_STATS` at the preprocessor level. However, the compilation error indicates that `page_pool_get_stats()` is being treated as void, which means the `CONFIG_PAGE_POOL_STATS` symbol is not being defined during the driver build, even though the code block is still being compiled.
> 
> The ENA driver's `#ifdef CONFIG_PAGE_POOL_STATS` guard relies on the kernel's kconfig symbols being properly propagated to the out-of-tree driver build environment. The compilation error suggests that the kernel headers are not correctly exporting `CONFIG_PAGE_POOL_STATS` during compilation.
> 
> We'd appreciate if the nixpkgs maintainers could verify that the Linux 7.2 kernel package is correctly propagating kernel headers and kconfig symbols to external driver builds.
> 
> On the ENA side, we will also consider making our config guards more robust to handle edge cases in header propagation (using `IS_ENABLED(CONFIG_PAGE_POOL_STATS)` instead of `#ifdef`).
> 
> In the meantime, using the in-tree ENA driver (CONFIG_ENA_ETHERNET=m) is a solid workaround since it's compiled in the same environment where CONFIG_PAGE_POOL_STATS is always visible, as you've done.

i dont think so... seems like to me that the cause is in https://github.com/torvalds/linux/commit/81a4d039537a89e7619aa94c5b6db051ae0b180c `page_pool_get_stats` signature got changed to void but even on amazn-drivers@master its still treated as bool

https://github.com/amzn/amzn-drivers/blob/master/kernel/linux/ena/ena_ethtool.c#L386

same goes for our pinned version

https://github.com/amzn/amzn-drivers/blob/ena_linux_2.17.2/kernel/linux/ena/ena_ethtool.c#L386

@sorz please take a look at

```diff
diff --git i/pkgs/os-specific/linux/ena/default.nix w/pkgs/os-specific/linux/ena/default.nix
index fe9f85cb0599..d00037ef1e3d 100644
--- i/pkgs/os-specific/linux/ena/default.nix
+++ w/pkgs/os-specific/linux/ena/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   gitUpdater,
   kernel,
   kernelModuleMakeFlags,
@@ -23,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {

   hardeningDisable = [ "pic" ];

+  patches = [
+    # Linux 7.2 signature change
+    (fetchpatch2 {
+      url = "https://github.com/amzn/amzn-drivers/commit/907a1686e35458b8e3bc5b406609473bee7da39a.patch";
+      hash = "sha256-KG85r4m868mc6+QlBdoE06FQcSG2JiDPFHjfRgxfkHY=";
+    })
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
   makeFlags = kernelModuleMakeFlags;

```
