From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sun, 15 Feb 2026 10:38:13 +0000
Message-ID: <489947.c3904196259@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3904196259
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for posting how to apply that patch! Unfortunately I get the following build error now:
> 
> ```
> error: Cannot build '/nix/store/qbpwj6wwmbai1mlbwqqjkrpvjff8pwdg-nvidia-x11-580.119.02-6.19.drv'.
>        Reason: builder failed with exit code 2.
>        Output paths:
>          /nix/store/2kxdn30kj50c69ii32pcs1rjc4nqd4p3-nvidia-x11-580.119.02-6.19
>          /nix/store/7va9rz0lxdqasi5r2licmfab8n9ahx41-nvidia-x11-580.119.02-6.19-bin
>          /nix/store/8xrr0q86p1w0psa780fyr7fzj4ai62hc-nvidia-x11-580.119.02-6.19-firmware
>          /nix/store/nf2325dq2m8jrs39pvhg07jnlhmhs2c8-nvidia-x11-580.119.02-6.19-lib32
>        Last 25 log lines:
>        >       |                         ^~~~~~~~~~
>        > /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
>        >    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
>        >       |                                          ^~~~~~
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-platform-pm.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-pci.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-procfs.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-p2p.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/os-interface.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-dmabuf.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-vtophys.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-nano-timer.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-bpmp.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-pat.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-acpi.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-vm.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-platform.o] Error 1
>        > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-usermap.o] Error 1
>        > make[3]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:2055: .] Error 2
>        > make[2]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
>        > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-580.119.02/kernel'
>        > make[1]: *** [Makefile:248: __sub-make] Error 2
>        > make[1]: Leaving directory '/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source'
>        > make: *** [Makefile:138: modules] Error 2
> ```
> 
> Does anyone have an idea what I might be doing wrong?

Sure. You're using version 580.119.02 but the patch is for 590. Make sure you're using the latest nvidia driver. 

base = config.boot.kernelPackages.nvidiaPackages.latest;
