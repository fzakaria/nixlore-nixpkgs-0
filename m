From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-open
Date: Tue, 24 Feb 2026 15:05:07 +0000
Message-ID: <492422.c3952707765@nixpkgs.nixlore.dev>
In-Reply-To: <492422@nixpkgs.nixlore.dev>
References: <492422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492422#issuecomment-3952707765
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seemingly having a similair issue, but the logs seem to differ. this is on trying to build with the latest 6.19 Kernel:

```
> make[5]: *** Waiting for unfinished jobs....
       > nvidia-uvm/uvm_hmm.c: In function 'fill_dst_pfn':
       > nvidia-uvm/uvm_hmm.c:2143:9: error: too few arguments to function 'zone_device_page_init'; expected 3, have 1
       >  2143 |         zone_device_page_init(dpage);
       >       |         ^~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/include/linux/mm.h:33,
       >                  from ././common/inc/nv-pgprot.h:30,
       >                  from ././common/inc/nv-linux.h:33,
       >                  from nvidia-uvm/uvm_linux.h:40,
       >                  from nvidia-uvm/uvm_common.h:43,
       >                  from nvidia-uvm/uvm_va_block_types.h:27,
       >                  from nvidia-uvm/uvm_hmm.h:29,
       >                  from nvidia-uvm/uvm_hmm.c:24:
       > /nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/include/linux/memremap.h:227:6: note: declared here
       >   227 | void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
       >       |      ^~~~~~~~~~~~~~~~~~~~~
       > make[5]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/scripts/Makefile.build:289: nvidia-uvm/uvm_hmm.o] Error 1
       > make[4]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/Makefile:2055: .] Error 2
       > make[3]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source'
       > make[1]: *** [Makefile:138: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run:
         nix log /nix/store/ajqw2fm73yw003fcicsc0v4jjk5pdf15-nvidia-open-6.19.3-590.48.01.drv
error: Cannot build '/nix/store/g84pm0qm4nckbq2cv3ral176c7d30sbh-linux-6.19.3-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xygrj2885hxz77iw9j8j155iflamn772-linux-6.19.3-modules
error: Build failed due to failed dependency
error: Cannot build '/nix/store/ds2gxxlh6whkavij6cp4w0kprbd7hr34-linux-6.19.3-modules-shrunk.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/80ivxz0cf5na32x67gf40g3abdydisv7-linux-6.19.3-modules-shrunk
error: Cannot build '/nix/store/qqicfl41msjrmk7m5wicgwqdviqndj5l-nixos-system-nixos-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w6s15rkhgicnxszpzd8pz8zng67xg5hl-nixos-system-nixos-26.05.20260223.2fc6539
```
