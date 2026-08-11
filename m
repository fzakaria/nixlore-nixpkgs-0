From: "sollniss" <sollniss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnustep-make: packages built with it retain the full clang/llvm/gcc closure (~1.6 GB)
Date: Tue, 11 Aug 2026 08:06:59 +0000
Message-ID: <551383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551383
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Packages built through gnustep-make keep a runtime reference to the entire compiler toolchain, because build-time Objective-C compile flags are embedded verbatim into installed executables and wrappers.

On `x86_64-linux`, `sogo` carries 1.62 GB of compiler it never uses:

| path | narSize | required |
| --- | --- | --- |
| `clang-21.1.8-lib` | 813.0 MB | no |
| `llvm-21.1.8-lib` | 540.2 MB | no |
| `gcc-15.3.0` | 264.4 MB | no |
| `gcc-15.3.0-lib` | 9.8 MB | yes (`libstdc++.so.6`, `libgcc_s.so.1`) |
| `gcc-15.3.0-libgcc` | 0.2 MB | yes |

Nothing links against clang. `ldd` over SOGo's libraries and bundles resolves only `libgcc_s.so.1` and `libstdc++.so.6`, both from `gcc-15.3.0-lib`.

The distinguishing factor appears to be whether the package is being built by gnustep-make, rather than merely depending on `gnustep-base`:

| package | built with gnustep-make | toolchain in closure |
| --- | --- | --- |
| `sogo` | yes | 1.62 GB |
| `sope` | yes | 1.62 GB |
| `gnustep-gui` | yes | 1.62 GB |
| `owl-compositor` | yes | 1.62 GB |
| `unar` | links the library | clean |
| `hopper` | prebuilt binary | clean |

Disclosure: I used claude to debug this.

### Steps to reproduce

The closure can be read straight from the binary cache:

```console
$ nix path-info -rs --store https://cache.nixos.org $(nix eval --raw nixpkgs#sogo) \
    | grep -E 'clang.*-lib|llvm.*-lib|-gcc-[0-9]'
/nix/store/73lk7kk1h234kzaimnq1700y5fan72py-clang-21.1.8-lib   852337016
/nix/store/dvxkcf5x8hxyrqhy2zkzzhi7zn8x2zdi-llvm-21.1.8-lib    566487864
/nix/store/qrn789mrv652j7f5bcjp367npzpcyvdi-gcc-15.3.0         277265344
```

```console
$ nix why-depends --store https://cache.nixos.org \
    $(nix eval --raw nixpkgs#sogo) $(nix eval --raw nixpkgs#llvmPackages.clang-unwrapped.lib)
/nix/store/0g3bg7hcbnz1v93rx1mjqqgq8v3ndmip-sogo-5.12.9
└───/nix/store/73lk7kk1h234kzaimnq1700y5fan72py-clang-21.1.8-lib
```

Substituting `sogo` for `sope`, `gnustep-gui` or `owl-compositor` gives the same result. `unar` and `hopper` appear fine.

### Expected behaviour

Packages built with `gnustep-make` should retain only the compiler runtime
libraries they actually link against (`gcc-lib` and `gcc-libgcc`) and not the full clang/llvm/gcc toolchain.

Library consumers of `gnustep-base` already behave this way: `unar` was one of the packages reported in #117208 and is clean today, so the multiple-outputs work in #207443 is still doing its job for that case.

### Screenshots

_No response_

### Relevant log output

```console
`--precise`, run against a realised `aarch64-linux` closure, points at the
string responsible:


/nix/store/…-sogo-5.12.9
└───bin/.sogo-ealarms-notify-wrapped: …-gcc-15.3.0 -B /nix/store/ipiz3ybz…-clang-21.1.8-lib/lib -nostdlibi…
    → /nix/store/ipiz3ybz…-clang-21.1.8-lib


The same file also drags in `gnustep-base`'s `dev` output, which propagates `out`:


/nix/store/…-sogo-5.12.9
└───bin/.sogo-ealarms-notify-wrapped: …-21.1.8-dev -isystem /nix/store/sxny89i…-gnustep-base-1.29.0-dev/include…
    → /nix/store/sxny89i…-gnustep-base-1.29.0-dev
    └───nix-support/propagated-build-inputs: …-lib /nix/store/486y0x5g…-gnustep-base-1.29.0…
        → /nix/store/486y0x5g…-gnustep-base-1.29.0


`sope` is affected via a different file, `bin/connect-EOAdaptor`, carrying the
same embedded flags.

Separately, `gnustep-base`'s `out` output holds the toolchain in
`$out/GNUstep.conf`:


NIX_GNUSTEP_SYSTEM_TOOLS="…/pkg-config-wrapper-0.29.2/bin:…/gnustep-make-2.9.3/…:…/clang-wrapper-21.1.8/bin:…"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.11 (Zokor), 26.11.20260807.f13ff45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/cc7ff4ysismx0c3778v8gc6b14plrz3z-source`

### Notify maintainers

@ashalkhakov @dblsaiko: gnustep-make / gnustep-base
@jceb: sogo
@Artturin: diagnosed #117208 and authored the #207443 fix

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551383
