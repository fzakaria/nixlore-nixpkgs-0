From: "no1melman" <no1melman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yt6801: kernel build errors in 6.17.5
Date: Fri, 31 Oct 2025 15:22:09 +0000
Message-ID: <457272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457272
X-GitHub-Login: no1melman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Configuration:
```nix
  boot.kernelParams = [
    "acpi.ec_no_wakeup=1" # Fixes ACPI wakeup issues
    "amdgpu.dcdebugmask=0x10" # Fixes Wayland slowdowns/freezes
  ];
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.extraModulePackages = [
    pkgs.linuxPackages_latest.tuxedo-drivers
    pkgs.linuxPackages_latest.yt6801
  ];
```

Error:
```
building the system configuration...
error: builder for '/nix/store/grsby7r0khrzdmzv3vf21i4qbqjd8381-yt6801-1.0.29-20240812.drv' failed with exit code 2;
       last 25 log lines:
       >   433 |     struct fxgmac_pdata *pdata = from_timer(pdata, t, expansion.phy_poll_tm);
       >       |                                  ^~~~~~~~~~
       >       |                                  mod_timer
       > fuxi-gmac-phy.c:433:55: error: 'expansion' undeclared (first use in this function)
       >   433 |     struct fxgmac_pdata *pdata = from_timer(pdata, t, expansion.phy_poll_tm);
       >       |                                                       ^~~~~~~~~
       > fuxi-gmac-phy.c:433:55: note: each undeclared identifier is reported only once for each function it appears in
       > fuxi-gmac-phy.c: In function 'fxgmac_phy_timer_init':
       > fuxi-gmac-phy.c:476:5: error: implicit declaration of function 'init_timer_key' [-Wimplicit-function-declaration]
       >   476 |     init_timer_key(&pdata->expansion.phy_poll_tm, NULL, 0, "fuxi_phy_link_update_timer", NULL);
       >       |     ^~~~~~~~~~~~~~
       > fuxi-gmac-phy.c: In function 'fxgmac_phy_timer_destroy':
       > fuxi-gmac-phy.c:493:5: error: implicit declaration of function 'del_timer_sync'; did you mean 'dev_mc_sync'? [-Wimplicit-function-declaration]
       >   493 |     del_timer_sync(&pdata->expansion.phy_poll_tm);
       >       |     ^~~~~~~~~~~~~~
       >       |     dev_mc_sync
       > make[5]: *** [/nix/store/ahxl1xsbmpvf4xl5ghq2lr0bxl7ycqn1-linux-6.17.5-dev/lib/modules/6.17.5/source/scripts/Makefile.build:287: fuxi-gmac-phy.o] Error 1
       > make[4]: *** [/nix/store/ahxl1xsbmpvf4xl5ghq2lr0bxl7ycqn1-linux-6.17.5-dev/lib/modules/6.17.5/source/Makefile:2011: .] Error 2
       > make[3]: *** [/nix/store/ahxl1xsbmpvf4xl5ghq2lr0bxl7ycqn1-linux-6.17.5-dev/lib/modules/6.17.5/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/src'
       > make[2]: *** [/nix/store/ahxl1xsbmpvf4xl5ghq2lr0bxl7ycqn1-linux-6.17.5-dev/lib/modules/6.17.5/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/ahxl1xsbmpvf4xl5ghq2lr0bxl7ycqn1-linux-6.17.5-dev/lib/modules/6.17.5/build'
       > make[1]: *** [Makefile:32: modules] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:33: modules] Error 2
       For full logs, run:
         nix log /nix/store/grsby7r0khrzdmzv3vf21i4qbqjd8381-yt6801-1.0.29-20240812.drv
error: 1 dependencies of derivation '/nix/store/4r5jzlgyh2fqrxkb3f326n9pgmsrjzk7-linux-6.17.5-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b8nksi04ix68ky2zxbmxsr133z571r2z-nixos-system-melman-laptop-nixos-25.05.20251027.daf6dc4.drv' failed to build
```

### Steps to reproduce

Modify configuration, run `nixos-rebuild`

### Expected behaviour

It builds the kernel with the yt6801 driver included

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.05 (Warbler), 25.05.20251027.daf6dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457272
