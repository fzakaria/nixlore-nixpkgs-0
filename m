From: "christoph-cullmann" <christoph-cullmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.avr.buildPackages.gcc: build error e.g. in QMK as -fPIC and -fPIE are added per default
Date: Sun, 12 Oct 2025 16:51:27 +0000
Message-ID: <451396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451396
X-GitHub-Login: christoph-cullmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Since some weeks on nixos unstable, all stuff in QMK that uses avr-gcc fails to compile with errors like:

```
Compiling: .build/obj_ferris_sweep_christoph-cullmann/src/community_modules.c                      cc1: error: ‘-fPIC’ is not supported [-Werror=PIC]
cc1: error: ‘-fPIE’ is not supported [-Werror=PIE]
cc1: all warnings being treated as errors
 [ERRORS]
```

I checked QMK, that doesn't add these flags, it seems they are added per default by the nixos avr stuff.

Could it be that -fPIC and -fPIE sneaked in with one of the last updates?

### Steps to reproduce

Install qmk, a default call to 

qmk doctor

will fail with some error in

```
Ψ Found avr-gcc version 14.3.0
☒ Failed to compile a simple program with avr-gcc, return code 1
☒ Command: avr-gcc -mmcu=atmega32u4 -x c -o /tmp/tmpgohs9zua/test.elf /tmp/tmpgohs9zua/test.c

```

### Expected behaviour

qmk doctor should pass without errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11pre875086.0b4defa25843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qhpqw694xpsjp5is8vrmlk1674sk8d5n-nixos/nixos`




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
GitHub: https://github.com/NixOS/nixpkgs/issues/451396
