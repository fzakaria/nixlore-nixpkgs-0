From: "kkerwin1" <kkerwin1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-drm
Date: Tue, 14 Oct 2025 20:36:24 +0000
Message-ID: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057
X-GitHub-Login: kkerwin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

System conf:

{
  hardware.graphics = { enable = true; };
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false; # Also fails to build with open = true
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
};

nix-rebuild switch

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nvidia-drm/nvidia-drm-drv.c:237:18: error: initialization of 'struct drm_framebuffer * (*)(struct drm_device *, struct drm_file *, const struct drm_format_info *, const struct drm_mode_fb_cmd2 *)' from incompatible pointer type 'struct drm_framebuffer * (*)(struct drm_device *, struct drm_file *, const struct drm_mode_fb_cmd2 *)' [-Wincompatible-pointer-types]
  237 |     .fb_create = nv_drm_framebuffer_create,
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-drm/nvidia-drm-drv.c:237:18: note: (near initialization for 'nv_mode_config_funcs.fb_create')
make[4]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/scripts/Makefile.build:287: nvidia-drm/nvidia-drm-drv.o] Error 1
make[4]: *** Waiting for unfinished jobs....
nvidia-drm/nvidia-drm-fb.c: In function 'nv_drm_internal_framebuffer_create':
nvidia-drm/nvidia-drm-fb.c:276:9: error: passing argument 3 of 'drm_helper_mode_fill_fb_struct' from incompatible pointer type [-Wincompatible-pointer-types]
  276 |         cmd);
      |         ^~~
      |         |
      |         struct drm_mode_fb_cmd2 *
In file included from /nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_atomic_helper.h:33,
                 from nvidia-drm/nvidia-drm-helper.h:191,
                 from nvidia-drm/nvidia-drm-fb.c:32:
/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_modeset_helper.h:37:67: note: expected 'const struct drm_format_info *' but argument is of type 'struct drm_mode_fb_cmd2 *'
   37 |                                     const struct drm_format_info *info,
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
nvidia-drm/nvidia-drm-fb.c:271:5: error: too few arguments to function 'drm_helper_mode_fill_fb_struct'
  271 |     drm_helper_mode_fill_fb_struct(
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_modeset_helper.h:35:6: note: declared here
   35 | void drm_helper_mode_fill_fb_struct(struct drm_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/scripts/Makefile.build:287: nvidia-drm/nvidia-drm-fb.o] Error 1
make[3]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/Makefile:2011: .] Error 2
make[2]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-570.153.02/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source'
make: *** [Makefile:115: modules] Error 2
error: builder for '/nix/store/vk7kmx09k21kj9h4si3c394g1bk4vj9p-nvidia-x11-570.153.02-6.17.1.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/fgky9ck64ss8zrjad1h2q61gvs5dhk2b-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i2mi4sx0pmzs9ankj0a2rzjbf6r3i5y4-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vcc0kajdxrjhcqnpj1m83x42nyk1i96j-linux-6.17.1-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fv51l7faqyg29dn1hh9q57fa77ypk8l9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5g08pm9x81qlm28nkj22mgkmjjfpgkvv-nixos-system-frodo-25.05.811135.7e297ddff44a.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.05 (Warbler), 25.05.811135.7e297ddff44a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ksi9xf6s8lf4mrwrgl4cl1h8lg1xbfip-nixos-25.05/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452057
