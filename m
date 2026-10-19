From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onetbb
Date: Mon, 19 Oct 2026 11:27:08 +0000
Message-ID: <575963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575963
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

```sh
nix build --no-link --rebuild --cores 6 github:NixOS/nixpkgs/6fcc160353f63555b560f25588925133c8f61f2a#onetbb
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/348249869

### Relevant log output

```console
Start  30: test_mutex
 30/140 Test  #30: test_mutex ...............................***Failed    2.92 sec
[doctest] doctest version is "2.4.11"
[doctest] run with "--help" for options
===============================================================================
test/tbb/test_mutex.cpp:113:
TEST CASE:  Transaction test

test/tbb/test_mutex.cpp:109: FATAL ERROR: REQUIRE( n_transactions_attempted.load(std::memory_order_relaxed) ) is NOT correct!
  values: REQUIRE( 0 )
  logged: ERROR for 0x5555555a1702: transactions were never attempted

===============================================================================
[doctest] test cases:      12 |      11 passed | 1 failed | 0 skipped
[doctest] assertions: 1528573 | 1528572 passed | 1 failed |
[doctest] Status: FAILURE!
```

### Additional context

#453597 fails on the same test but building for the previous version `2022.2.0` on 32-bit `i686-linux`.
Debian already disabled this test: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1094260
Its source https://github.com/uxlfoundation/oneTBB/blob/f0d4aba544ab15d7d3d5937aad314b538dd90672/test/tbb/test_mutex.cpp#L109 haven't changed since the initial open-source commit https://github.com/uxlfoundation/oneTBB/commits/51c0b2f742920535178560f31c6e91065bf87b41/


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.19800101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.23.1) 2.35.2`
 - nixpkgs: `/nix/store/k1vyrhach56zhxf4835z5whii9mdr485-source`


### Notify maintainers

@silvanshade @thoughtpolice @hesiod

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575963
