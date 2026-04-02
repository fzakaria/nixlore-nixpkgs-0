From: "calliecameron" <calliecameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_19.virtualboxGuestAdditions
Date: Thu, 02 Apr 2026 12:32:24 +0000
Message-ID: <506002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506002
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

`nix-build '<nixpkgs>' --attr linuxKernel.packages.linux_6_19.virtualboxGuestAdditions`

This happens when trying to install nixos in VirtualBox from the latest minimal iso (nixos-minimal-25.11.8478.bcd464ccd2a1-x86_64-linux.iso) - in this case the installation can only complete if `virtualisation.virtualbox.guest.enable` is set to false in the generated hardware-configuration.nix.

### Can Hydra reproduce this build failure?

Hydra search is currently returning a 500, so I can't see the package's status there.

### Link to Hydra build job

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/j5pa918ndp45j0h7z34r6rdc01qa57gd-VirtualBox-GuestAdditions-7.2.4-6.19.10.drv
building '/nix/store/j5pa918ndp45j0h7z34r6rdc01qa57gd-VirtualBox-GuestAdditions-7.2.4-6.19.10.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/64wna48yrnrr785fhkvmd992calh70ca-VirtualBox-GuestAdditions-builder-6.19.10-7.2.4/VBoxGuestAdditions-amd64.tar.bz2
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1774540266 of file "./sbin/VBoxService"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
=== Building 'vboxguest' module ===
make[1]: Entering directory '/build/src/vboxguest-7.2.4_NixOS/vboxguest'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build M=/build/src/vboxguest-7.2.4_NixOS/vboxguest SRCROOT=/build/src/vboxguest-7.2.4_NixOS/vboxguest -j24 modules
make[2]: Entering directory '/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build'
make[3]: Entering directory '/build/src/vboxguest-7.2.4_NixOS/vboxguest'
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
make[3]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxguest'
make[2]: Leaving directory '/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build'
make[1]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxguest'

=== Building 'vboxsf' module ===
make[1]: Entering directory '/build/src/vboxguest-7.2.4_NixOS/vboxsf'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build M=/build/src/vboxguest-7.2.4_NixOS/vboxsf SRCROOT=/build/src/vboxguest-7.2.4_NixOS/vboxsf -j24 modules
make[2]: Entering directory '/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build'
make[3]: Entering directory '/build/src/vboxguest-7.2.4_NixOS/vboxsf'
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
make[3]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxsf'
make[2]: Leaving directory '/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build'
make[1]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxsf'

=== Building 'vboxvideo' module ===
make[1]: Entering directory '/build/src/vboxguest-7.2.4_NixOS/vboxvideo'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build M=/build/src/vboxguest-7.2.4_NixOS/vboxvideo SRCROOT=/build/src/vboxguest-7.2.4_NixOS/vboxvideo -j24 modules
make[2]: Entering directory '/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build'
make[3]: Entering directory '/build/src/vboxguest-7.2.4_NixOS/vboxvideo'
  CC [M]  hgsmi_base.o
  CC [M]  modesetting.o
  CC [M]  vbox_drv.o
  CC [M]  vbox_fb.o
  CC [M]  vbox_irq.o
  CC [M]  vbox_main.o
  CC [M]  vbox_mode.o
  CC [M]  vbox_ttm.o
  CC [M]  vbva_base.o
  CC [M]  vbox_prime.o
  CC [M]  vbox_hgsmi.o
In file included from vbox_err.h:89,
                 from vboxvideo_guest.h:32,
                 from modesetting.c:26:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
In file included from vbox_mode.c:34:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
In file included from vbox_prime.c:27:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
In file included from vbox_fb.c:40:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'pmd_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         pmd_ERROR
In file included from vbox_err.h:89,
                 from vboxvideo_guest.h:32,
                 from vbva_base.c:26:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
In file included from vbox_hgsmi.c:28:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
In file included from vbox_main.c:30:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
In file included from vbox_irq.c:29:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
In file included from vbox_drv.c:35:
vbox_drv.h: In function 'vbox_bo_reserve':
In file included from vbox_ttm.c:30:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
vbox_main.c: In function 'vbox_hw_init':
vbox_main.c:397:9: warning: implicit declaration of function 'DRM_INFO'; did you mean 'DRM_IO'? [-Wimplicit-function-declaration]
  397 |         DRM_INFO("VRAM %08x\n", vbox->full_vram_size);
      |         ^~~~~~~~
      |         DRM_IO
vbox_ttm.c: In function 'vbox_mm_init':
In file included from hgsmi_base.c:26:
vbox_drv.h: In function 'vbox_bo_reserve':
vbox_ttm.c:431:15: error: too many arguments to function 'ttm_device_init'
  431 |         ret = ttm_device_init(&vbox->ttm.bdev,
      |               ^~~~~~~~~~~~~~~
In file included from /nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/include/drm/ttm/ttm_bo.h:39,
                 from vbox_drv.h:171:
/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/include/drm/ttm/ttm_device.h:298:5: note: declared here
  298 | int ttm_device_init(struct ttm_device *bdev, const struct ttm_device_funcs *funcs,
      |     ^~~~~~~~~~~~~~~
vbox_drv.h:504:25: warning: implicit declaration of function 'DRM_ERROR'; did you mean 'SO_ERROR'? [-Wimplicit-function-declaration]
  504 |                         DRM_ERROR("reserve failed %p\n", bo);
      |                         ^~~~~~~~~
      |                         SO_ERROR
vbox_main.c: In function 'vbox_driver_lastclose':
vbox_main.c:558:17: error: too few arguments to function 'drm_fb_helper_restore_fbdev_mode_unlocked'
  558 |                 drm_fb_helper_restore_fbdev_mode_unlocked(&vbox->fbdev->helper);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from vbox_drv.h:165:
/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/include/drm/drm_fb_helper.h:257:5: note: declared here
  257 | int drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
vbox_fb.c: In function 'vboxfb_create':
vbox_fb.c:334:16: warning: implicit declaration of function 'drm_fb_helper_alloc_info'; did you mean 'drm_fb_helper_fill_info'? [-Wimplicit-function-declaration]
  334 |         info = drm_fb_helper_alloc_info(helper);
      |                ^~~~~~~~~~~~~~~~~~~~~~~~
      |                drm_fb_helper_fill_info
vbox_fb.c:334:14: error: assignment to 'struct fb_info *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
  334 |         info = drm_fb_helper_alloc_info(helper);
      |              ^
vbox_main.c: In function 'vbox_gem_free_object':
vbox_main.c:654:9: warning: implicit declaration of function 'ttm_bo_put'; did you mean 'ttm_bo_pin'? [-Wimplicit-function-declaration]
  654 |         ttm_bo_put(&vbox_bo->bo);
      |         ^~~~~~~~~~
      |         ttm_bo_pin
make[5]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/scripts/Makefile.build:289: vbox_ttm.o] Error 1
make[5]: *** Waiting for unfinished jobs....
vbox_fb.c:410:9: warning: implicit declaration of function 'DRM_DEBUG_KMS' [-Wimplicit-function-declaration]
  410 |         DRM_DEBUG_KMS("allocated %dx%d\n", fb->width, fb->height);
      |         ^~~~~~~~~~~~~
make[5]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/scripts/Makefile.build:289: vbox_main.o] Error 1
make[5]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/scripts/Makefile.build:289: vbox_fb.o] Error 1
make[4]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/Makefile:2065: .] Error 2
make[3]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxvideo'
make[2]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build'
make[1]: *** [/build/src/vboxguest-7.2.4_NixOS/vboxvideo/Makefile-footer.gmk:146: vboxvideo] Error 2
make[1]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxvideo'
make: *** [Makefile:73: vboxvideo] Error 1
error: Cannot build '/nix/store/j5pa918ndp45j0h7z34r6rdc01qa57gd-VirtualBox-GuestAdditions-7.2.4-6.19.10.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/6mnngml291sfx9l1by3v0npndhw72j3x-VirtualBox-GuestAdditions-7.2.4-6.19.10
       Last 25 log lines:
       >       |                ^~~~~~~~~~~~~~~~~~~~~~~~
       >       |                drm_fb_helper_fill_info
       > vbox_fb.c:334:14: error: assignment to 'struct fb_info *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
       >   334 |         info = drm_fb_helper_alloc_info(helper);
       >       |              ^
       > vbox_main.c: In function 'vbox_gem_free_object':
       > vbox_main.c:654:9: warning: implicit declaration of function 'ttm_bo_put'; did you mean 'ttm_bo_pin'? [-Wimplicit-function-declaration]
       >   654 |         ttm_bo_put(&vbox_bo->bo);
       >       |         ^~~~~~~~~~
       >       |         ttm_bo_pin
       > make[5]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/scripts/Makefile.build:289: vbox_ttm.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > vbox_fb.c:410:9: warning: implicit declaration of function 'DRM_DEBUG_KMS' [-Wimplicit-function-declaration]
       >   410 |         DRM_DEBUG_KMS("allocated %dx%d\n", fb->width, fb->height);
       >       |         ^~~~~~~~~~~~~
       > make[5]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/scripts/Makefile.build:289: vbox_main.o] Error 1
       > make[5]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/scripts/Makefile.build:289: vbox_fb.o] Error 1
       > make[4]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/Makefile:2065: .] Error 2
       > make[3]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxvideo'
       > make[2]: *** [/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/gxkxlc8jgjmyyx3n6m05b8lplaja397h-linux-6.19.10-dev/lib/modules/6.19.10/build'
       > make[1]: *** [/build/src/vboxguest-7.2.4_NixOS/vboxvideo/Makefile-footer.gmk:146: vboxvideo] Error 2
       > make[1]: Leaving directory '/build/src/vboxguest-7.2.4_NixOS/vboxvideo'
       > make: *** [Makefile:73: vboxvideo] Error 1
       For full logs, run:
         nix-store -l /nix/store/j5pa918ndp45j0h7z34r6rdc01qa57gd-VirtualBox-GuestAdditions-7.2.4-6.19.10.drv
```
### Additional context

Hydra search is currently returning a 500, so I can't see the package's status there.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-20-generic, Linux Mint, 22.1 (Xia), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs-25.11"`
 - nixpkgs: `/nix/store/vp19lhqwj59bg1algxaaxnjaj33hlbma-nixpkgs-25.11/nixpkgs`

### Notify maintainers

@svanderburg @FriedrichAltheide

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506002
