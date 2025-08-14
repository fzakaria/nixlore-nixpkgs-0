From: "Zazamuch" <Zazamuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Thu, 14 Aug 2025 14:41:03 +0000
Message-ID: <429624.c3188708215@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3188708215
X-GitHub-Login: Zazamuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This same issue, I wanted switch to the kernel 6.16 from 6.14 and during this NVIDIA blocked me :C 

GPU: NVIDIA GeForce RTX 407
Kernel: 6.14.11
OS: NixOS 25.05.807027.3ff0e34b1383 (Warbler) x86_64

fail for:
package = config.boot.kernelPackages.nvidiaPackages.stable;
package = config.boot.kernelPackages.nvidiaPackages.beta;


```
  boot.kernelPackages = pkgs.linuxPackages_latest;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = true;
    nvidiaSettings = true;
```

The error:

```
nvidia/nv.c:3881:9: note: in expansion of macro 'NV_KMALLOC_ATOMIC'
 3881 |         NV_KMALLOC_ATOMIC(nvet, sizeof(nvidia_event_t));
      |         ^~~~~~~~~~~~~~~~~
nvidia/nv-dmabuf.c: In function 'nv_dma_buf_map':
nvidia/nv-dmabuf.c:844:9: error: implicit declaration of function 'dma_buf_attachment_is_dynamic' [-Wimplicit-function-declaration]
  844 |         dma_buf_attachment_is_dynamic(attachment) &&
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from nvidia/nv-nano-timer.c:31:
nvidia/nv-nano-timer.c: In function 'nv_alloc_nano_timer':
././common/inc/nv-linux.h:564:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  564 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-nano-timer.c:90:5: note: in expansion of macro 'NV_KMALLOC'
   90 |     NV_KMALLOC(nv_nstimer, sizeof(nv_nano_timer_t));
      |     ^~~~~~~~~~
make[5]: *** [/nix/store/y478qqp091rhm10gq9312baml7j1768k-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/y478qqp091rhm10gq9312baml7j1768k-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
make[3]: *** [/nix/store/y478qqp091rhm10gq9312baml7j1768k-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/kernel-open'
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/y478qqp091rhm10gq9312baml7j1768k-linux-6.16-dev/lib/modules/6.16.0/source'
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2
error: builder for '/nix/store/jbfkljhqbjvhnr207jai2335v8lkqang-nvidia-open-6.16-570.153.02.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/s2wvyzlrpbqxiaq5msgmh485s7jsr9zw-linux-6.16-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kx0ga78f14g4q8jah6n98z41pg7jhzyg-nixos-system-nixos-25.05.808080.ddae11e58c0c.drv' failed to build
```

It seems only open are affected, this works for me:

  hardware.nvidia = {
    open = false
