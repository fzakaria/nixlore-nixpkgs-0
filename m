From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtommath: mp_set_double missing on Darwin
Date: Mon, 08 Jun 2026 05:06:10 +0000
Message-ID: <529388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529388
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I'm trying to fix the Ladybird build on Darwin, but it cannot find the symbol `_mp_set_double`. Looking at the source from the package, that declaration is gated behind `__STDC_IEC_599__` or `__GCC_IEC_559`. On Linux, `glibc` defines this header value, but with clang on Darwin this value is missing. The `vcpkg` port that the project normally uses patches the define to enable it.

I am mostly opening up this issue because I want to make a PR for this but see two ways forward.

1. Follow `vcpkg` and patch the file, either removing the define guard entirely (patch possibly dependent on this being Darwin), or adding a branch to the guard to make it trigger.
2. Add a CFLAG define one of these values. In theory this might be worse seeing as it could have a wider impact, but the IEC_559 value only shows up in two other places, neither of which end up in the resulting package, so this would effectively have the same effect as patching the binary, but without having to apply patches.

You could ask, why do these patches? Should not the system rejecting this be taken as the correct path? I respond that, on the version posted on GitHub, the symbol is gated not just behind those, but it could alternately simply be on x86_64 or aarch64 or a variety of architectures, so it *should* work fine, and (as noted below) both patches work.

Alternately, this could be considered as working as intended and the patches / modification should be kept local to the (yet-to-be-PR'd) Ladybird darwin package modification. I can confirm (after a lovely 30min compile time, twice) that both modifications do work as intended for this use case although I have not yet tested whether doing a patch like this would cause any regressions on other dependencies of `libtommath`.

Anyways, I just was wondering which approach (or ignore and leave for the one derivation) is the correct approach for the problem at hand; I'm willing to do all of the work to get a PR for this (as I already have most of the work done for either approach).

### Steps to reproduce

`nix build nixpkgs#libtommath; nm -g result/lib/libtommath.dylib | grep mp_set_double`

### Expected behaviour

The output of the above command should have an entry for `mp_set_double`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
, nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/slrb6y4glmnzavmh5bfzh0fnxbvbm6wk-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

The package doesn't have any maintainers listed, so I'm just pinging the last two (non-automatic) committers to this file; apologies if this was not the correct course of action:

@emilazy @siraben 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529388
