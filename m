From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsRocm.firefox-unwrapped
Date: Thu, 18 Jun 2026 12:20:07 +0000
Message-ID: <532959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532959
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Try to build `pkgsRocm.firefox`. `nix build github:NixOS/nixpkgs/nixos-unstable\#pkgsRocm.firefox`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.pkgsRocm.firefox-unwrapped.x86_64-linux

### Relevant log output

```console
[From the log tail]

    Finished `release` profile [optimized] target(s) in 5m 36s
toolkit/crashreporter/client/app/crashreporter
:
../../../../config/nsinstall -R -m 755 '../../../../x86_64-unknown-linux-gnu/release/crashreporter' '../../../../dist/bin'
make[3]: Leaving directory '/build/firefox-152.0/objdir/toolkit/crashreporter/client/app'
ld.lld: warning: /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:2095:7: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering
/nix/store/60yws997abq732c46vrhb2q28xaa5piq-llvm-binutils-wrapper-21.1.8/bin/ld.lld: line 292: 153966 Killed                     /nix/store/q4wkcqswfjy90v78h213xl5s8qicp8ds-llvm-binutils-21.1.8/bin/ld.lld ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
clang++: error: linker command failed with exit code 137 (use -v to see invocation)
make[3]: *** [/build/firefox-152.0/config/rules.mk:531: ../../../dist/bin/libxul.so] Error 1
make[3]: Leaving directory '/build/firefox-152.0/objdir/toolkit/library/build'
make[2]: *** [/build/firefox-152.0/config/recurse.mk:72: toolkit/library/build/target] Error 2
make[2]: Leaving directory '/build/firefox-152.0/objdir'
make[1]: *** [/build/firefox-152.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-152.0/objdir'
make: *** [/build/firefox-152.0/config/rules.mk:357: default] Error 2
```

### Additional context

Firefox 152 fails to build on ROCm but earlier versions work and 152 works on non-ROCm: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.firefox-unwrapped.x86_64-linux

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.8, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260504_53ab7375`
 - channels(root): `"home-manager, nixos"`
 - channels(axel): `""`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`
```

### Notify maintainers

@NixOS/rocm, Firefox: @booxter @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532959
