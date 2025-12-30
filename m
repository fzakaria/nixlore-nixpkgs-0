From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: usb-modeswitch-2.6.0
Date: Tue, 30 Dec 2025 19:53:50 +0000
Message-ID: <475392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475392
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- nixpkgs/master

### Steps to reproduce

build from master

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/ii706mf35ann71afijrlrcqxqzmgdb5l-usb-modeswitch-2.6.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3kpz04ak2gbbz5p18qn6s258kdjq938i-usb-modeswitch-2.6.0
       Last 25 log lines:
       > patching file usb_modeswitch_dispatcher.tcl
       > applying patch /nix/store/dcbm2c5av3yrs32gw6ci7sw0lq9ym47x-pkg-config.patch
       > patching file Makefile
       > Hunk #1 succeeded at 2 with fuzz 1.
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash PREFIX=\$\(out\) ETCDIR=/etc USE_UPSTART=false USE_SYSTEMD=true SYSDIR=\$\(out\)/lib/systemd/system UDEVDIR=\$\(out\)/lib/udev
       > gcc -o usb_modeswitch usb_modeswitch.c -Wall -Wno-deprecated-declarations `pkg-config --libs --cflags libusb-1.0`
       > usb_modeswitch.c: In function 'main':
       > usb_modeswitch.c:573:28: error: too many arguments to function 'get_current_config_value'; expected 0, have 1
       >   573 |         currentConfigVal = get_current_config_value(dev);
       >       |                            ^~~~~~~~~~~~~~~~~~~~~~~~ ~~~
       > In file included from usb_modeswitch.c:59:
       > usb_modeswitch.h:55:5: note: declared here
       >    55 | int get_current_config_value();
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~
       > usb_modeswitch.c:775:52: error: too many arguments to function 'get_current_config_value'; expected 0, have 1
       >   775 |                                 currentConfigVal = get_current_config_value(dev);
       >       |                                                    ^~~~~~~~~~~~~~~~~~~~~~~~ ~~~
       > usb_modeswitch.h:55:5: note: declared here
       >    55 | int get_current_config_value();
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~
       > make: *** [Makefile:37: usb_modeswitch] Error 1
       For full logs, run:
         nix log /nix/store/ii706mf35ann71afijrlrcqxqzmgdb5l-usb-modeswitch-2.6.0.drv
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251230.04245c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/z66a4q1hikrskvw5fm956lilya831pjh-source`

### Notify maintainers

@MarcWeber @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475392
