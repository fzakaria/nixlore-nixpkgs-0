From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sbc on armv7l-linux
Date: Tue, 03 Mar 2026 09:14:55 +0000
Message-ID: <496150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496150
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#sbc --system armv7l-linux

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

no

### Relevant log output
```console
249 |         ((void (*)(int16_t *, int32_t *, const FIXED_T*)) \
      |         ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  250 |                 sbc_analyze_eight_armv6)((in), (out), (consts))
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~
sbc/sbc_primitives_armv6.c:275:9: note: in expansion of macro 'sbc_analyze_eight'
  275 |         sbc_analyze_eight(x + 0, out, analysis_consts_fixed8_simd_even);
      |         ^~~~~~~~~~~~~~~~~
sbc/sbc_primitives_armv6.c: In function 'sbc_analyze_1b_8s_armv6_odd':
sbc/sbc_primitives_armv6.c:284:9: error: too many arguments to function 'sbc_analyze_eight_armv6'; expected 0, have 3
  284 |         sbc_analyze_eight_armv6(x, out, analysis_consts_fixed8_simd_odd);
      |         ^~~~~~~~~~~~~~~~~~~~~~~ ~
sbc/sbc_primitives_armv6.c:96:36: note: declared here
   96 | static void __attribute__((naked)) sbc_analyze_eight_armv6()
      |                                    ^~~~~~~~~~~~~~~~~~~~~~~
sbc/sbc_primitives_armv6.c: In function 'sbc_analyze_1b_8s_armv6_even':
sbc/sbc_primitives_armv6.c:291:9: error: too many arguments to function 'sbc_analyze_eight_armv6'; expected 0, have 3
  291 |         sbc_analyze_eight_armv6(x, out, analysis_consts_fixed8_simd_even);
      |         ^~~~~~~~~~~~~~~~~~~~~~~ ~
sbc/sbc_primitives_armv6.c:96:36: note: declared here
   96 | static void __attribute__((naked)) sbc_analyze_eight_armv6()
      |                                    ^~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:731: sbc/sbc_primitives_armv6.lo] Error 1
make: *** [Makefile:468: all] Error 2
```
### Additional context
```
git log|head                               
commit f8770a9d174376ac2890b7e133f72f1f49ccb29c
Merge: af11050802af dd51f3e0fc59
Author: Vincent Laporte <vbgl@users.noreply.github.com>
Date:   Tue Mar 3 04:47:33 2026 +0000

    ocamlPackages.cudd: init at 0.1.3 (#494805)


```
I used emulatedSystems and arm builder from https://nixbuild.net/ to build the package

either build on arm machine or enable
```

  boot.binfmt.emulatedSystems = [
    "aarch64-linux"
    "armv7l-linux"
  ];
  nix.settings.system-features = [
    "gccarch-armv7-a"
    "gccarch-armv8-a"
  ];
```
workaround for this issue
```

    sbc =
      if final.stdenv.hostPlatform.system == "armv7l-linux" then
        super.sbc.overrideAttrs (old: {
          NIX_CFLAGS_COMPILE = (old.NIX_CFLAGS_COMPILE or "") + " -std=gnu17";
        })
      else
        super.sbc;

```
related to https://github.com/NixOS/nixpkgs/issues/475479

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3-cachyos, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/9hii73qdc40pl3cfqglnmw10kia2hqwf-nixpkgs-patched`

### Notify maintainers

this package is used by

bluez-alsa @oxij

bluez no maintainers

pipewire @K900

pulseaudio no maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496150
