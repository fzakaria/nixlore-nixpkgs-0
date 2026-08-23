From: "shaibran" <shaibran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: fix build against Linux 7.2
Date: Sun, 23 Aug 2026 11:15:35 +0000
Message-ID: <554254.c5385707318@nixpkgs.nixlore.dev>
In-Reply-To: <554254@nixpkgs.nixlore.dev>
References: <554254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554254#issuecomment-5385707318
X-GitHub-Login: shaibran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ENA quick update (amzn/amzn-drivers#383):

The ENA driver code is correctly guarded with `#ifdef CONFIG_PAGE_POOL_STATS` at the preprocessor level. However, the compilation error indicates that `page_pool_get_stats()` is being treated as void, which means the `CONFIG_PAGE_POOL_STATS` symbol is not being defined during the driver build, even though the code block is still being compiled.

The ENA driver's `#ifdef CONFIG_PAGE_POOL_STATS` guard relies on the kernel's kconfig symbols being properly propagated to the out-of-tree driver build environment. The compilation error suggests that the kernel headers are not correctly exporting `CONFIG_PAGE_POOL_STATS` during compilation.

We'd appreciate if the nixpkgs maintainers could verify that the Linux 7.2 kernel package is correctly propagating kernel headers and kconfig symbols to external driver builds.

On the ENA side, we will also consider making our config guards more robust to handle edge cases in header propagation (using `IS_ENABLED(CONFIG_PAGE_POOL_STATS)` instead of `#ifdef`).

In the meantime, using the in-tree ENA driver (CONFIG_ENA_ETHERNET=m) is a solid workaround since it's compiled in the same environment where CONFIG_PAGE_POOL_STATS is always visible, as you've done.
