From: "AnarchoBooleanism" <AnarchoBooleanism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox-GuestAdditions: Package fails to build (7.2.18-6.18.55)
Date: Wed, 07 Oct 2026 02:09:02 +0000
Message-ID: <571147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571147
X-GitHub-Login: AnarchoBooleanism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When building the derivation from the `VirtualBox-GuestAdditions` package (when running `nix build`), the compiler behind that package throws an error, leading the derivation to fail to build, and ultimately, leading Nix to exit due to the build failure.

### Steps to reproduce

1. Create a flake with a bare minimum NixOS configuration, based on nixpkgs 26.05
2. In the NixOS configuration, set the `system` attribute to `x86_64-linux`
3. Import the `installer/cd-dvd/installation-cd-minimal.nix` module (from `modulesPath`)
4. Set the `virtualisation.virtualbox.guest.enable` attribute to `true`
5. Run `nix build .\#nixosConfigurations.<CONFIG-NAME>.config.system.build.images.iso`

### Expected behaviour

The package was supposed to build without incident.

### Screenshots

_No response_

### Relevant log output
```console
# NOTE: Another log is available at https://github.com/AnarchoBooleanism/nixos-cloud-init-installer/actions/runs/37527394326/job/112487759196 as well, under the "Build ISO image" step.

> nix build .#nixosConfigurations.x86_64.config.system.build.images.iso
warning: Git tree '/home/naguerr2/homelab/nixos-cloud-init-installer' is dirty
error: Cannot build '/nix/store/2wi1l3rpns9isj0qypp9vqlapqf5z9km-VirtualBox-GuestAdditions-7.2.18-6.18.55.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/r3l9hxcgbpfrn35p68ay5cmqglxwrw6a-VirtualBox-GuestAdditions-7.2.18-6.18.55
       Last 25 log lines:
       >   CC [M]  vbox_drv.o
       >   CC [M]  vbox_fb.o
       >   CC [M]  vbox_irq.o
       >   CC [M]  vbox_main.o
       >   CC [M]  vbox_mode.o
       >   CC [M]  vbox_ttm.o
       > vbox_main.c: In function 'vbox_driver_lastclose':
       > vbox_main.c:561:17: error: too few arguments to function 'drm_fb_helper_restore_fbdev_mode_unlocked'; expected 2, have 1
       >   561 |                 drm_fb_helper_restore_fbdev_mode_unlocked(&vbox->fbdev->helper);
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from vbox_drv.h:165,
       >                  from vbox_main.c:30:
       > /nix/store/x5fygsbyidqzpkp7i26xk67z8wg6nl55-linux-6.18.55-dev/lib/modules/6.18.55/source/include/drm/drm_fb_helper.h:257:5: note: declared here
       >   257 | int drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[5]: *** [/nix/store/x5fygsbyidqzpkp7i26xk67z8wg6nl55-linux-6.18.55-dev/lib/modules/6.18.55/source/scripts/Makefile.build:287: vbox_main.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/x5fygsbyidqzpkp7i26xk67z8wg6nl55-linux-6.18.55-dev/lib/modules/6.18.55/source/Makefile:2050: .] Error 2
       > make[3]: *** [/nix/store/x5fygsbyidqzpkp7i26xk67z8wg6nl55-linux-6.18.55-dev/lib/modules/6.18.55/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/src/vboxguest-7.2.18_NixOS/vboxvideo'
       > make[2]: *** [/nix/store/x5fygsbyidqzpkp7i26xk67z8wg6nl55-linux-6.18.55-dev/lib/modules/6.18.55/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/x5fygsbyidqzpkp7i26xk67z8wg6nl55-linux-6.18.55-dev/lib/modules/6.18.55/build'
       > make[1]: *** [/build/src/vboxguest-7.2.18_NixOS/vboxvideo/Makefile-footer.gmk:146: vboxvideo] Error 2
       > make[1]: Leaving directory '/build/src/vboxguest-7.2.18_NixOS/vboxvideo'
       > make: *** [Makefile:75: vboxvideo] Error 1
       For full logs, run:
         nix log /nix/store/2wi1l3rpns9isj0qypp9vqlapqf5z9km-VirtualBox-GuestAdditions-7.2.18-6.18.55.drv
error: Cannot build '/nix/store/yckcwiq301hhka1gqvygpcga3ilivla9-linux-6.18.55-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6fsc8qc8kxhd8dm0f91gag4sym15zjjj-linux-6.18.55-modules
error: Cannot build '/nix/store/zyf4rpxhncvq7sfgz4840ij3gbfkfplg-mount.vboxsf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rhzjj1qsvlna4db6hz9dwclsqi2fq54l-mount.vboxsf
error: Cannot build '/nix/store/gadw60xrv73wgxvha4zmbl5v57vnw8jj-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i9y93s9hafya20lwmjakhidwhgcn6z8g-system-path
error: Cannot build '/nix/store/kd35yki7l3z70w8n6j26v0lvmx1x77dj-unit-virtualbox.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9idns2dwjmshp6x2jzrdq7vkz0g232i2-unit-virtualbox.service
error: Cannot build '/nix/store/nn0jmjmnplp21mm1wrm2z66as5j91prr-unit-virtualboxClientClipboard.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/411jmbpd7xq7ff8j6nc7czd52vdlznkg-unit-virtualboxClientClipboard.service
error: Cannot build '/nix/store/g1xyagn0wchig6ky496flj49pgbx1iwk-linux-6.18.55-modules-shrunk.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r276a9789vb6cbaacsknyp8grvfsnb0x-linux-6.18.55-modules-shrunk
error: Cannot build '/nix/store/4s7wc92kn46lg5w5vsy7qcffvs2mdq9x-nixos-system-nixos-26.05.20261006.b253099.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a9kz9sj8m7ir3s8xk6i14r6x6dvi3h1p-nixos-system-nixos-26.05.20261006.b253099
error: Cannot build '/nix/store/5s58xhqhx9401l72jqzgv9jrwhh1snbf-closure-info.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lbal4hjzgnv3zavnk5y78flcpll785gp-closure-info
error: Cannot build '/nix/store/7hc3z71c99xxz9n5apb4wph5556nfz5z-efi-directory.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3x2d42vipb9517ywgxqd82j3fg5qnj0l-efi-directory
error: Cannot build '/nix/store/8v1y5mcj7azvzj1wgnwcq40vh629c9y5-initrd-linux-6.18.55.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jv1in4cdk0abdiagg5b0n9vmbch74w27-initrd-linux-6.18.55
error: Cannot build '/nix/store/3wsa8gp3d53qxkw40jal7k9r839hdj3h-nixos-minimal-26.05.20261006.b253099-x86_64-linux.iso.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4p42hbmxlkcn7kwb0sq2ngd6nqgxd2ag-nixos-minimal-26.05.20261006.b253099-x86_64-linux.iso
zsh: exit 1     nix build .#nixosConfigurations.x86_64.config.system.build.images.iso
```
### Additional context

This issue appears to be unique to version 7.2.18-6.18.55, as version 7.2.18-6.18.54 was able to build without incident (logs are available at https://github.com/AnarchoBooleanism/nixos-cloud-init-installer/actions/runs/36779800471/job/110106846595 under the "Build ISO image" step).

As well, in the above configuration(s), setting `virtualisation.virtualbox.guest.enable` to `false` (the attribute that led to the VirtualBox-GuestAdditions package being included) led to the Nix ISO build succeeding.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.05 (Yarara), 26.05.20260926.5e2305d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/pgy8nq09hh4mdgr30ir9v0lcjpz34vxb-source`

### Notify maintainers

@FriedrichAltheide

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571147
