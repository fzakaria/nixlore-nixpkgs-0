From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencbm: "cannot use keyword 'false' as enumeration constant" error in build process
Date: Thu, 05 Feb 2026 16:24:43 +0000
Message-ID: <487326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487326
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi there,
I was trying to upgrade opencbm after switching from the stable to the unstable release. `sudo nixos-rebuild switch` throws some errors and it seems, something crashed in the build process.

### Steps to reproduce

1. Switch from stable to unstable release
2. Add opencbm to you configuration.nix to install it
3. `sudo nixos-rebuild switch` will abort the process and throws some errors.

### Expected behaviour

The installation should be working.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/izq3z0whad62c5pamji8rvvzhvajjqik-opencbm-0.4.99.104.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104
       Last 25 log lines:
       > gcc -O2 -D_FORTIFY_SOURCE=2 -Wall -I../include -I../include/LINUX -DPREFIX=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104\" -DOPENCBM_CONFIG_FILE=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104/etc/opencbm.conf\" -fstack-protector  -DHAVE_LIBUSB=1 -DHAVE_LIBUSB1=1 -DHAVE_LIBUSB_1_0=1 -I/nix/store/kbin0714jdahqd917p6cpdflwbynibg8-libusb-1.0.29-dev/include/libusb-1.0 -I../../..//include/LINUX/ -I../../..//include/ -I../../ -I ../../..//../xum1541 -I../../..//libmisc -D_REENTRANT -fPIC -c -o xum1541.lo xum1541.c
       > gcc -O2 -D_FORTIFY_SOURCE=2 -Wall -I../include -I../include/LINUX -DPREFIX=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104\" -DOPENCBM_CONFIG_FILE=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104/etc/opencbm.conf\" -fstack-protector  -DHAVE_LIBUSB=1 -DHAVE_LIBUSB1=1 -DHAVE_LIBUSB_1_0=1 -I/nix/store/kbin0714jdahqd917p6cpdflwbynibg8-libusb-1.0.29-dev/include/libusb-1.0 -I../../..//include/LINUX/ -I../../..//include/ -I../../ -I ../../..//../xum1541 -I../../..//libmisc -D_REENTRANT -fPIC -c -o s1_s2_pp.lo s1_s2_pp.c
       > gcc -O2 -D_FORTIFY_SOURCE=2 -Wall -I../include -I../include/LINUX -DPREFIX=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104\" -DOPENCBM_CONFIG_FILE=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104/etc/opencbm.conf\" -fstack-protector  -DHAVE_LIBUSB=1 -DHAVE_LIBUSB1=1 -DHAVE_LIBUSB_1_0=1 -I/nix/store/kbin0714jdahqd917p6cpdflwbynibg8-libusb-1.0.29-dev/include/libusb-1.0 -I../../..//include/LINUX/ -I../../..//include/ -I../../ -I ../../..//../xum1541 -I../../..//libmisc -D_REENTRANT -fPIC -c -o parburst.lo parburst.c
       > gcc  -shared -o libopencbm-xum1541.so.0.4.99.104 -Wl,-soname -Wl,libopencbm-xum1541.so.0 archlib.lo xum1541.lo s1_s2_pp.lo parburst.lo -L../../..//libmisc -lmisc -L/nix/store/4v4ns2sw2qffrfaqz0zmqmz778ijzy7v-libusb-1.0.29/lib -lusb-1.0
       > ln -sf libopencbm-xum1541.so.0.4.99.104 libopencbm-xum1541.so.0
       > ln -sf libopencbm-xum1541.so.0 libopencbm-xum1541.so
       > make[1]: Leaving directory '/build/source/opencbm/lib/plugin/xum1541'
       > make -C xum1541cfg -f LINUX/Makefile all
       > make[1]: Entering directory '/build/source/xum1541cfg'
       > grep: warning: stray \ before #
       > grep: warning: stray \ before #
       > grep: warning: stray \ before #
       > grep: warning: stray \ before #
       > grep: warning: stray \ before #
       > gcc -g -O2 -D_FORTIFY_SOURCE=2 -Wall -I../include -I../include/LINUX -DPREFIX=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104\" -DOPENCBM_CONFIG_FILE=\"/nix/store/4r42537h1ia2vfp53ivq8hgsi7dqcgx8-opencbm-0.4.99.104/etc/opencbm.conf\" -fstack-protector  -g -DHAVE_LIBUSB=1 -DHAVE_LIBUSB1=1 -DHAVE_LIBUSB_1_0=1 -I/nix/store/kbin0714jdahqd917p6cpdflwbynibg8-libusb-1.0.29-dev/include/libusb-1.0 -I dfu-programmer-0.5.4/src -I ../opencbm/libmisc/ -I ../opencbm/include/ -Wall -o main.o -c main.c
       > In file included from dfu-programmer-0.5.4/src/arguments.h:24,
       >                  from dfu-programmer-0.5.4/src/commands.h:25,
       >                  from main.c:38:
       > dfu-programmer-0.5.4/src/dfu-bool.h:5:5: error: cannot use keyword 'false' as enumeration constant
       >     5 |     false = 0,
       >       |     ^~~~~
       > dfu-programmer-0.5.4/src/dfu-bool.h:5:5: note: 'false' is a keyword with '-std=c23' onwards
       > make[1]: *** [../opencbm/LINUX/prgrules.make:20: main.o] Error 1
       > make[1]: Leaving directory '/build/source/xum1541cfg'
       > make: *** [LINUX/Makefile:83: BUILDSYSTEM.xum1541cfg.all] Error 2
       For full logs, run:
         nix log /nix/store/izq3z0whad62c5pamji8rvvzhvajjqik-opencbm-0.4.99.104.drv
error: Cannot build '/nix/store/fzg91fqg7d4vfhrkclfclhawaljg4svd-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9rcgrvrvc5kgf0vkv7mld1aw8bl95k40-user-environment
error: Cannot build '/nix/store/kkd2yzqbjfknfsyy5l20k1h28vplafy4-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j6rp51h4xs7p4njil8ril2bw32xy0g4b-etc
error: Cannot build '/nix/store/a0cyi08zfzk84jzdhwzg52zzlnfmciqm-nixos-system-<redacted>-26.05.20260202.cb369ef.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/agkfa1p0ydl9wwsp4kgn314sdxn94471-nixos-system-<redacted>-26.05.20260202.cb369ef
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations.<redacted>.config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260202.cb369ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/8rqf4w66r61rp58ffqnpjni2zlg4cyhs-source`

### Notify maintainers

@svanderburg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487326
