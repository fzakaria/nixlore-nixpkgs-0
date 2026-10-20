From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_latest.tuxedo-drivers: build failure
Date: Tue, 20 Oct 2026 07:15:06 +0000
Message-ID: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After linux 7.3 update the tuxedo-driver package does not build anymore.



### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-26.05#linuxPackages_latest.tuxedo-drivers`


### Minimal reproducer

```nix

```

### Expected behaviour

It should build.  Also unclear for me, if it is related to the point that the drivers package got outdated:
https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers

A current version is 4.25.0

### Screenshots

_No response_

### Relevant log output

```console
error: build of '/nix/store/a4dhqb1r2d6izf4gssr6npfardx58fcl-tuxedo-drivers-7.3-4.20.1.drv' on 'ssh-ng://remotebuild@runner-1' failed: Cannot build '/nix/store/a4dhqb1r2d6izf4gssr6npfardx58fcl-tuxedo-drivers-7.3-4.20.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/19la2xsk40ylq8g4m143lsim18rydsz9-tuxedo-drivers-7.3-4.20.1
       Last 25 log lines:
       > src/clevo_acpi.c:258:16: note: (near initialization for 'clevo_acpi_driver')
       > src/clevo_acpi.c:264:10: error: 'struct acpi_driver' has no member named 'drv'
       >   264 |         .drv.pm = &clevo_driver_pm_ops
       >       |          ^~~
       > src/clevo_acpi.c:264:19: warning: excess elements in struct initializer
       >   264 |         .drv.pm = &clevo_driver_pm_ops
       >       |                   ^
       > src/clevo_acpi.c:264:19: note: (near initialization for 'clevo_acpi_driver')
       > src/clevo_acpi.c:268:1: warning: data definition has no type or storage class
       >   268 | module_acpi_driver(clevo_acpi_driver);
       >       | ^~~~~~~~~~~~~~~~~~
       > src/clevo_acpi.c:268:1: error: type defaults to 'int' in declaration of 'module_acpi_driver' [-Wimplicit-int]
       > src/clevo_acpi.c:268:1: error: parameter names (without types) in function declaration [-Wdeclaration-missing-parameter-type]
       > src/clevo_acpi.c:250:27: error: storage size of 'clevo_acpi_driver' isn't known
       >   250 | static struct acpi_driver clevo_acpi_driver = {
       >       |                           ^~~~~~~~~~~~~~~~~
       > src/clevo_acpi.c:250:27: warning: 'clevo_acpi_driver' defined but not used [-Wunused-variable]
       > make[5]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/scripts/Makefile.build:290: src/clevo_acpi.o] Error 1
       > make[4]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/scripts/Makefile.build:551: src] Error 2
       > make[3]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:2229: .] Error 2
       > make[2]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/build'
       > make: *** [Makefile:29: all] Error 2
       For full logs, run:
         nix log /nix/store/a4dhqb1r2d6izf4gssr6npfardx58fcl-tuxedo-drivers-7.3-4.20.1.drv
error: Cannot build '/nix/store/a4dhqb1r2d6izf4gssr6npfardx58fcl-tuxedo-drivers-7.3-4.20.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/19la2xsk40ylq8g4m143lsim18rydsz9-tuxedo-drivers-7.3-4.20.1
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11, NixOS, 26.05 (Yarara), 26.05.20261018.8ce7336`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/jp4c6jcd6sr11az6r2754d2ycify5ph1-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/576266
