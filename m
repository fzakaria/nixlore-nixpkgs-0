From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.angie
Date: Sat, 29 Aug 2026 16:42:53 +0000
Message-ID: <557745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557745
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build .#pkgsStatic.angie

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nix build .#pkgsStatic.angie
error: Cannot build '/nix/store/jwbfr2a4xv9cj3sp1dx2isz2izxykc04-angie-static-x86_64-unknown-linux-musl-1.12.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7zrknpbb9bm5r1h2rm05j8hvdnkxw3i3-angie-static-x86_64-unknown-linux-musl-1.12.1-doc
         /nix/store/i0mrc55g2qi2jz4nh5j32afqmxl1p6vp-angie-static-x86_64-unknown-linux-musl-1.12.1
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/an3lzs6jiinn7c73lxykmzzq67pighqf-angie-1.12.1.tar.gz
       > source root is angie-1.12.1
       > setting SOURCE_DATE_EPOCH to timestamp 1784232986 of file "angie-1.12.1/tests/xslt_params.t"
       > Running phase: patchPhase
       > applying patch /nix/store/lvjg423njbcgqsfpcapdz7nfv60dwzhn-nix-etag-1.15.4.patch
       > patching file src/http/ngx_http_core_module.c
       > Hunk #1 succeeded at 1959 (offset 283 lines).
       > Hunk #2 succeeded at 1977 (offset 283 lines).
       > applying patch /nix/store/zwz37yd9whxjj8inym5vg21b5plp1k0x-nix-skip-check-logs-path.patch
       > patching file auto/install
       > Hunk #1 succeeded at 153 with fuzz 2 (offset 5 lines).
       > Hunk #2 succeeded at 160 (offset 5 lines).
       > applying patch /nix/store/mg4h4ahh4xsf4w5bwgfqwk7b3gs6a7iv-102-sizeof_test_fix.patch
       > patching file auto/types/sizeof
       > Hunk #1 succeeded at 30 (offset 5 lines).
       > Hunk #2 FAILED at 46.
       > 1 out of 2 hunks FAILED -- saving rejects to file auto/types/sizeof.rej
       For full logs, run:
         nix log /nix/store/jwbfr2a4xv9cj3sp1dx2isz2izxykc04-angie-static-x86_64-unknown-linux-musl-1.12.1.drv
```

### Additional context

Root cause: nginx/generic.nix applies the OpenWrt cross-compilation patches
(101-104) whenever stdenv.hostPlatform != stdenv.buildPlatform. pkgsStatic
targets x86_64-unknown-linux-musl, so it counts as cross and the patches
apply. angie 1.12.1 refactored the affected configure scripts
(auto/cache, auto/utils, NGX_TEST_RUNNER, split compile/link), so
101-feature_test_fix, 102-sizeof_test_fix and 104-endianness_fix no longer
apply (103-sys_nerr applies with fuzz). Native builds skip the patches, so
CI stays green.

Suggested fix: stop applying the OpenWrt cross patches to angie. They are
nginx's workaround for a configure that cannot run its probe binaries under
cross; angie has its own mechanism (--test-runner), so the patches are both
non-applicable and unnecessary. Same-arch variants (pkgsStatic, pkgsLLVM)
run the probes natively and need no patches. True cross builds (arm64) are
a follow-up through angie's --test-runner, not these patches.

Two implementations are ready, both verified to build pkgsStatic.angie:

1. Opt-out in nginx/generic.nix (adds applyCrossPatches ? true gating the
   cross patch block; angie sets it false). Touches the shared nginx
   derivation. suorcd/nixpkgs branch fix-pkgsstatic-angie (99b6d4b9).

2. angie-only via overrideAttrs (strips the four OpenWrt patches from
   angie's patch list). nginx/generic.nix untouched. suorcd/nixpkgs branch
   angie-skip-cross-patches (268656f6).

Disclosure: this report and the proposed fixes were drafted with LLM
assistance (Hermes Agent, deepseek-v4-pro) and reviewed and verified by
the submitter.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.10-zen1, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ww3132d3ajq53n9xx2s8mic73jk91j4r-source`

### Notify maintainers

@Izorkin 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557745
