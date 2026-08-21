From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_7_2.evdi
Date: Fri, 21 Aug 2026 08:38:43 +0000
Message-ID: <554981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554981
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Check out current nixpkgs master (or nixos-unstable).
2. Run: `nix-build -A linuxKernel.packages.linux_7_2.evdi`
3. The module fails to compile against the 7.2 DRM headers.

The same failure hits `linuxPackages_latest.evdi`. Anyone using DisplayLink on the latest kernel is affected, because the NixOS `displaylink` module pulls `config.boot.kernelPackages.evdi`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342446762

### Relevant log output

```console
evdi_modeset.c:76:75: error: passing argument 1 of 'drm_atomic_get_new_crtc_state' from incompatible pointer type [-Wincompatible-pointer-types]
evdi_modeset.c:183:27: error: initialization of 'void (*)(struct drm_crtc *, struct drm_atomic_commit *)' from incompatible pointer type 'void (*)(struct drm_crtc *, struct drm_atomic_state *)' [-Wincompatible-pointer-types]
evdi_modeset.c:229:76: error: passing argument 1 of 'drm_atomic_get_old_plane_state' from incompatible pointer type [-Wincompatible-pointer-types]
evdi_modeset.c:327:76: error: passing argument 1 of 'drm_atomic_get_old_plane_state' from incompatible pointer type [-Wincompatible-pointer-types]
evdi_modeset.c:393:26: error: initialization of 'void (*)(struct drm_plane *, struct drm_atomic_commit *)' from incompatible pointer type 'void (*)(struct drm_plane *, struct drm_atomic_state *)' [-Wincompatible-pointer-types]
evdi_modeset.c:402:26: error: initialization of 'void (*)(struct drm_plane *, struct drm_atomic_commit *)' from incompatible pointer type 'void (*)(struct drm_plane *, struct drm_atomic_state *)' [-Wincompatible-pointer-types]
make[5]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/scripts/Makefile.build:289: evdi_modeset.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:2187: .] Error 2
make[3]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
make[2]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:83: module] Error 2
make: *** [Makefile:13: module] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260816.e5bdc4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/sq9916jrhr3f0sgj37v09zjsr6hi7ss7-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554981
