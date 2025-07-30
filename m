From: "m5kR10bHxS" <m5kR10bHxS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure:linuxKernel.packages.linux_6_16.openrazer
Date: Wed, 30 Jul 2025 23:55:40 +0000
Message-ID: <429710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429710
X-GitHub-Login: m5kR10bHxS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

[razer-mice (copy).nix.txt](https://github.com/user-attachments/files/21519309/razer-mice.copy.nix.txt)

If I import the attached module into configuration.nix, the package fails to build. Obviously, the filename has been changed from razer-mice.nix so that I could attach it to this report.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[gumby@tesla:/etc/nixos]$ fup
[sudo] password for gumby: 

[gumby@tesla:/etc/nixos]$ nup
building the system configuration...
error: builder for '/nix/store/cr7ca9ab6nha7sp80z259irjgxfz37ms-openrazer-3.10.1-6.16.drv' failed with exit code 2;
       last 25 log lines:
       > Running phase: buildPhase
       > build flags: -j4 SHELL=/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/bash ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build KERNELDIR=/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build
       >
       > :: Compiling OpenRazer kernel modules
       > ========================================
       > make -C /nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build M=/build/source/driver modules
       > make[1]: Entering directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build'
       > make[2]: Entering directory '/build/source/driver'
       >   CC [M]  razerkbd_driver.o
       >   CC [M]  razercommon.o
       >   CC [M]  razerchromacommon.o
       >   CC [M]  razermouse_driver.o
       > razermouse_driver.c: In function 'razer_mouse_init':
       > razermouse_driver.c:4940:5: error: implicit declaration of function 'hrtimer_init'; did you mean 'hrtimers_init'? [-Wimplicit-function-declaration]
       >  4940 |     hrtimer_init(&dev->repeat_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
       >       |     ^~~~~~~~~~~~
       >       |     hrtimers_init
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: razermouse_driver.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source/driver'
       > make[1]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build'
       > make: *** [Makefile:38: driver] Error 2
       For full logs, run:
         nix log /nix/store/cr7ca9ab6nha7sp80z259irjgxfz37ms-openrazer-3.10.1-6.16.drv
error: 1 dependencies of derivation '/nix/store/b9fy1rscbxv0w34ydlrv3p0zliq7g80n-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7rdqz2xv0jfp75xg59504qbfdivsw6p7-nixos-system-feynman-25.05.20250729.1f08a4d.drv' failed to build
```

### Additional context

linuxKernel.packages.linux_6_15.openrazer would not build last month and now, neither does linuxKernel.packages.linux_6_16.openrazer. Presumably, the problem(s) is one in the same. 

When I search Hydra, I get the following response:
500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%linuxKernel.packages.linux_6_16.openrazer%', 2='10'] at /nix/store/ncj0b0blpqng8p0p59qc23lrdlly4yfp-hydra-0.1.20250717.b812bb5/libexec/hydra/lib/Hydra/Controller/Root.pm line 521
[Hydra](http://nixos.org/hydra) 0.1.20250717.b812bb5 (using nix-2.29.2 and nix-eval-jobs-2.29.0)

### System metadata

[gumby@tesla:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/1l18ynbd52x2xq8asyqbdhdngwvhvich-source`

### Notify maintainers

@evanjs @roelvandijk @Lucus16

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429710
