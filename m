From: "AnarchoBooleanism" <AnarchoBooleanism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: Graphical NixOS installation fails
Date: Tue, 18 Aug 2026 23:38:58 +0000
Message-ID: <553961.c5335593036@nixpkgs.nixlore.dev>
In-Reply-To: <553961@nixpkgs.nixlore.dev>
References: <553961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553961#issuecomment-5335593036
X-GitHub-Login: AnarchoBooleanism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I am running into a similar issue when building an ISO with nixos-generators, using nixpkgs 26.05, with `virtualisation.virtualbox.guest.enable` set to `true`. This did not occur at least a week prior.

As well, my only module import for this build is `${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix`. 

Here is a log snippet:
```console
building '/nix/store/m1wnqq5dmdwfw989yhbk4fl7i4mc0df8-VirtualBox-GuestAdditions-7.2.14-6.18.44.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/bksq9d0342ijdvmhp8cnpps0ghly4g7q-VirtualBox-GuestAdditions-builder-6.18.44-7.2.14/VBoxGuestAdditions-amd64.tar.bz2
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1786472477 of file "./sbin/VBoxService"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
=== Building 'vboxguest' module ===
make[1]: Entering directory '/build/src/vboxguest-7.2.14_NixOS/vboxguest'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build M=/build/src/vboxguest-7.2.14_NixOS/vboxguest SRCROOT=/build/src/vboxguest-7.2.14_NixOS/vboxguest -j4 modules
make[2]: Entering directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
make[3]: Entering directory '/build/src/vboxguest-7.2.14_NixOS/vboxguest'
  CC [M]  VBoxGuest-linux.o
  CC [M]  VBoxGuest-common.o
  CC [M]  common/string/strformatrt.o
  CC [M]  combined-agnostic.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxguest.o
  MODPOST Module.symvers
  CC [M]  vboxguest.mod.o
  CC [M]  .module-common.o
  LD [M]  vboxguest.ko
  BTF [M] vboxguest.ko
Skipping BTF generation for vboxguest.ko due to unavailability of vmlinux
make[3]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxguest'
make[2]: Leaving directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
make[1]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxguest'

=== Building 'vboxsf' module ===
make[1]: Entering directory '/build/src/vboxguest-7.2.14_NixOS/vboxsf'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build M=/build/src/vboxguest-7.2.14_NixOS/vboxsf SRCROOT=/build/src/vboxguest-7.2.14_NixOS/vboxsf -j4 modules
make[2]: Entering directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
make[3]: Entering directory '/build/src/vboxguest-7.2.14_NixOS/vboxsf'
  CC [M]  vfsmod.o
  CC [M]  dirops.o
  CC [M]  lnkops.o
  CC [M]  regops.o
  CC [M]  utils.o
  CC [M]  VBoxGuestR0LibGenericRequest.o
  CC [M]  VBoxGuestR0LibHGCM.o
  CC [M]  VBoxGuestR0LibIdc.o
  CC [M]  VBoxGuestR0LibIdc-unix.o
  CC [M]  VBoxGuestR0LibInit.o
  CC [M]  VBoxGuestR0LibPhysHeap.o
  CC [M]  VBoxGuestR0LibSharedFolders.o
  LD [M]  vboxsf.o
  MODPOST Module.symvers
  CC [M]  vboxsf.mod.o
  CC [M]  .module-common.o
  LD [M]  vboxsf.ko
  BTF [M] vboxsf.ko
Skipping BTF generation for vboxsf.ko due to unavailability of vmlinux
make[3]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxsf'
make[2]: Leaving directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
make[1]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxsf'

=== Building 'vboxvideo' module ===
make[1]: Entering directory '/build/src/vboxguest-7.2.14_NixOS/vboxvideo'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build M=/build/src/vboxguest-7.2.14_NixOS/vboxvideo SRCROOT=/build/src/vboxguest-7.2.14_NixOS/vboxvideo -j4 modules
make[2]: Entering directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
make[3]: Entering directory '/build/src/vboxguest-7.2.14_NixOS/vboxvideo'
  CC [M]  hgsmi_base.o
  CC [M]  modesetting.o
  CC [M]  vbox_drv.o
  CC [M]  vbox_fb.o
vbox_fb.c: In function 'vboxfb_create':
vbox_fb.c:336:16: warning: implicit declaration of function 'drm_fb_helper_alloc_info'; did you mean 'drm_fb_helper_fill_info'? [-Wimplicit-function-declaration]
  336 |         info = drm_fb_helper_alloc_info(helper);
      |                ^~~~~~~~~~~~~~~~~~~~~~~~
      |                drm_fb_helper_fill_info
vbox_fb.c:336:14: error: assignment to 'struct fb_info *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
  336 |         info = drm_fb_helper_alloc_info(helper);
      |              ^
  CC [M]  vbox_irq.o
make[5]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/scripts/Makefile.build:287: vbox_fb.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/Makefile:2050: .] Error 2
make[3]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxvideo'
make[2]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
make[1]: *** [/build/src/vboxguest-7.2.14_NixOS/vboxvideo/Makefile-footer.gmk:146: vboxvideo] Error 2
make[1]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxvideo'
make: *** [Makefile:75: vboxvideo] Error 1
error: Cannot build '/nix/store/m1wnqq5dmdwfw989yhbk4fl7i4mc0df8-VirtualBox-GuestAdditions-7.2.14-6.18.44.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/00f806j5rbrfcd34nwlg5pvb51yqd8f0-VirtualBox-GuestAdditions-7.2.14-6.18.44
       Last 25 log lines:
       > make[2]: Entering directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
       > make[3]: Entering directory '/build/src/vboxguest-7.2.14_NixOS/vboxvideo'
       >   CC [M]  hgsmi_base.o
       >   CC [M]  modesetting.o
       >   CC [M]  vbox_drv.o
       >   CC [M]  vbox_fb.o
       > vbox_fb.c: In function 'vboxfb_create':
       > vbox_fb.c:336:16: warning: implicit declaration of function 'drm_fb_helper_alloc_info'; did you mean 'drm_fb_helper_fill_info'? [-Wimplicit-function-declaration]
       >   336 |         info = drm_fb_helper_alloc_info(helper);
       >       |                ^~~~~~~~~~~~~~~~~~~~~~~~
       >       |                drm_fb_helper_fill_info
       > vbox_fb.c:336:14: error: assignment to 'struct fb_info *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
       >   336 |         info = drm_fb_helper_alloc_info(helper);
       >       |              ^
       >   CC [M]  vbox_irq.o
       > make[5]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/scripts/Makefile.build:287: vbox_fb.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/Makefile:2050: .] Error 2
       > make[3]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxvideo'
       > make[2]: *** [/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/ypj3z8k02dcqzh7lpb7wa49ynmp8ipkh-linux-6.18.44-dev/lib/modules/6.18.44/build'
       > make[1]: *** [/build/src/vboxguest-7.2.14_NixOS/vboxvideo/Makefile-footer.gmk:146: vboxvideo] Error 2
       > make[1]: Leaving directory '/build/src/vboxguest-7.2.14_NixOS/vboxvideo'
       > make: *** [Makefile:75: vboxvideo] Error 1
       For full logs, run:
         nix log /nix/store/m1wnqq5dmdwfw989yhbk4fl7i4mc0df8-VirtualBox-GuestAdditions-7.2.14-6.18.44.drv
error: Cannot build '/nix/store/bfl6bpcxv3zbwl865zcczc3zdvaxydrq-linux-6.18.44-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d7b3j9qjn6crab77rhy5dj83993b82pn-linux-6.18.44-modules
error: Cannot build '/nix/store/g5sylwnxbb6b5qqv60p7cla7dwjpmpji-mount.vboxsf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i1i7dcmpgnmb1j3jwwb7gd6kv0nfh2g8-mount.vboxsf
error: Cannot build '/nix/store/pk9g95cqjwyvj93p814vyxba03ym00cd-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jz2v61aqlj093mafcw53wgszzbnribvg-system-path
error: Cannot build '/nix/store/hi2y6sd4mq4wzdxqkvhwrchs0zh7m9kr-unit-virtualbox.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/blf0cr9hs86zkisy062gixyn8npbxgan-unit-virtualbox.service
error: Cannot build '/nix/store/grvzfz7wpqhk1mcsmj2ni80lgraj60c1-unit-virtualboxClientClipboard.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/skm8gizrp8l69m73mipkri4yp5fbjs29-unit-virtualboxClientClipboard.service
error: Cannot build '/nix/store/rsy77qp9gl93rm3wg24ap0h2zxmpf7gh-linux-6.18.44-modules-shrunk.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bjbm8s87jg90ywc11awz9rp88ranqqkv-linux-6.18.44-modules-shrunk
error: Cannot build '/nix/store/af4p1szy6bxpiaj79spf6vx01ivl7ibi-nixos-system-nixos-26.05.20260814.02e0898.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z7604nm7k901xkd7r6rzdfzkbj799ni2-nixos-system-nixos-26.05.20260814.02e0898
error: Cannot build '/nix/store/s7hqv0ciybl80jsbhlj3834klrvnm8bf-closure-info.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pianz8axh2inb7mj4gk5wyr72v5y9kvb-closure-info
error: Cannot build '/nix/store/9ahxqwn7gszfvi6dpw9iy0yzx2448zzf-efi-directory.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g5fa8msdfcm5iwd6czakz9k6d5dkb993-efi-directory
error: Cannot build '/nix/store/m26avcc3x8hfsbxb1ainpm5ghrvr4p7w-initrd-linux-6.18.44.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xjpwwxriw8zrsrsyk47gzygcywa2yvnj-initrd-linux-6.18.44
error: Cannot build '/nix/store/hgc3bddgwnbxp01bf6ypd34j69w81kws-nixos-minimal-26.05.20260814.02e0898-x86_64-linux.iso.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f002n8xhilx6frn5q7k31bnfmxmpypsg-nixos-minimal-26.05.20260814.02e0898-x86_64-linux.iso
Error: Process completed with exit code 1.

```
