From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sun, 01 Mar 2026 07:06:56 +0000
Message-ID: <489947.c3979346408@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3979346408
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kernel 6.19 restructured DRM GEM object APIs in a way that breaks NVIDIA 570.x/580.x drivers. Three options: apply the CachyOS patch via a NixOS overlay (with correct sha256), pin to kernel 6.18, or use NVIDIA 580.126.18 which has native 6.19 support. Working nix configs for all three: https://cacheoverflow.dev/blog/eFi2Lw4W

Nvidia 590.x is broken as well on 6.19.x

```bash
error: builder for '/nix/store/g6cnq07kr0cf2a24h342kbp4m39ibfaz-nvidia-open-6.19.3-590.48.01.drv' failed with exit code 2;
       last 50 log lines:
       > nvidia-uvm/uvm_pmm_gpu.c:3063:18: note: (near initialization for 'uvm_pmm_devmem_ops.folio_free')
       > nvidia-uvm/uvm_pmm_gpu.c:3002:13: note: 'devmem_page_free' declared here
       >  3002 | static void devmem_page_free(struct page *page)
       >       |             ^~~~~~~~~~~~~~~~
       > nvidia-uvm/uvm_pmm_gpu.c:3168:6: error: 'const struct dev_pagemap_ops' has no member named 'page_free'
       >  3168 |     .page_free = device_coherent_page_free,
       >       |      ^~~~~~~~~
       > nvidia-uvm/uvm_pmm_gpu.c:3168:18: error: initialization of 'void (*)(struct folio *)' from incompatible pointer type 'void (*)(struct page *)' [-Wincompatible-pointer-types]
       >  3168 |     .page_free = device_coherent_page_free,
       >       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~
       > nvidia-uvm/uvm_pmm_gpu.c:3168:18: note: (near initialization for 'uvm_device_coherent_pgmap_ops.folio_free')
       > nvidia-uvm/uvm_pmm_gpu.c:3161:13: note: 'device_coherent_page_free' declared here
       >  3161 | static void device_coherent_page_free(struct page *page)
       >       |             ^~~~~~~~~~~~~~~~~~~~~~~~~
       > nvidia-uvm/uvm_pmm_gpu.c:3305:6: error: 'const struct dev_pagemap_ops' has no member named 'page_free'
       >  3305 |     .page_free = device_p2p_page_free,
       >       |      ^~~~~~~~~
       > nvidia-uvm/uvm_pmm_gpu.c:3305:18: error: initialization of 'void (*)(struct folio *)' from incompatible pointer type 'void (*)(struct page *)' [-Wincompatible-pointer-types]
       >  3305 |     .page_free = device_p2p_page_free,
       >       |                  ^~~~~~~~~~~~~~~~~~~~
       > nvidia-uvm/uvm_pmm_gpu.c:3305:18: note: (near initialization for 'uvm_device_p2p_pgmap_ops.folio_free')
       > nvidia-uvm/uvm_pmm_gpu.c:3151:13: note: 'device_p2p_page_free' declared here
       >  3151 | static void device_p2p_page_free(struct page *page)
       >       |             ^~~~~~~~~~~~~~~~~~~~
       > make[5]: *** [/nix/store/13rqri35li4yng72wkswy4khz5w0kxd7-linux-6.19.3-dev/lib/modules/6.19.3-cachyos/source/scripts/Makefile.build:289: nvidia-uvm/uvm_pmm_gpu.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > nvidia-uvm/uvm_hmm.c: In function 'fill_dst_pfn':
       > nvidia-uvm/uvm_hmm.c:2143:9: error: too few arguments to function 'zone_device_page_init'; expected 3, have 1
       >  2143 |         zone_device_page_init(dpage);
       >       |         ^~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/13rqri35li4yng72wkswy4khz5w0kxd7-linux-6.19.3-dev/lib/modules/6.19.3-cachyos/source/include/linux/mm.h:33,
       >                  from ././common/inc/nv-pgprot.h:30,
       >                  from ././common/inc/nv-linux.h:33,
       >                  from nvidia-uvm/uvm_linux.h:40,
       >                  from nvidia-uvm/uvm_common.h:43,
       >                  from nvidia-uvm/uvm_va_block_types.h:27,
       >                  from nvidia-uvm/uvm_hmm.h:29,                                                                                                          >                  from nvidia-uvm/uvm_hmm.c:24:
       > /nix/store/13rqri35li4yng72wkswy4khz5w0kxd7-linux-6.19.3-dev/lib/modules/6.19.3-cachyos/source/include/linux/memremap.h:227:6: note: declared here
       >   227 | void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
       >       |      ^~~~~~~~~~~~~~~~~~~~~
       > make[5]: *** [/nix/store/13rqri35li4yng72wkswy4khz5w0kxd7-linux-6.19.3-dev/lib/modules/6.19.3-cachyos/source/scripts/Makefile.build:289: nvidia-uvm/uvm_hmm.o] Error 1
       > make[4]: *** [/nix/store/13rqri35li4yng72wkswy4khz5w0kxd7-linux-6.19.3-dev/lib/modules/6.19.3-cachyos/source/Makefile:2060: .] Error 2
       > make[3]: *** [/nix/store/13rqri35li4yng72wkswy4khz5w0kxd7-linux-6.19.3-dev/lib/modules/6.19.3-cachyos/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/13rqri35li4yng72wkswy4khz5w0kxd7-linux-6.19.3-dev/lib/modules/6.19.3-cachyos/source'
       > make[1]: *** [Makefile:138: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run:
               nix log /nix/store/g6cnq07kr0cf2a24h342kbp4m39ibfaz-nvidia-open-6.19.3-590.48.01.drv
error: 1 dependencies of derivation '/nix/store/dpgs1nr6prswbxbxn0kbx5gkdz5093k1-linux-6.19.3-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j9wcfr8rrx08l2bklwgdq98hgpg7bxpi-linux-6.19.3-modules-shrunk.drv' failed to build
```
