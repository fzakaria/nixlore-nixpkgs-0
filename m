From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build: gnutls-3.8.10 testsuite fails on zen5
Date: Fri, 05 Sep 2025 00:24:57 +0000
Message-ID: <440279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440279
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(sorry for the premature send)

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. set build architecture to zen5:
```nix
  nixpkgs.hostPlatform = {
    gcc.arch = "znver5";
    gcc.tune = "znver5";
    system = "x86_64-linux";
  };
```
2. Build an app with dependency on ffmpeg-headless like python matplotlib -> vscode-ms-python-extension.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Relevant log output

```console
error: builder for '/nix/store/kjvn01v1chy8zpd9sq0w97yv2aps8gvb-gnutls-3.8.10.drv' failed with exit code 2;
       last 25 log lines:
       > SKIP p11-kit-load.sh (exit status: 77)
       >
       > ============================================================================
       > Testsuite summary for GnuTLS 3.8.10
       > ============================================================================
       > # TOTAL: 506
       > # PASS:  449
       > # SKIP:  56
       > # XFAIL: 0
       > # FAIL:  1
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See tests/test-suite.log
       > Please report to bugs@gnutls.org
       > ============================================================================
       > make[4]: *** [Makefile:10364: test-suite.log] Error 1
       > make[4]: Leaving directory '/build/gnutls-3.8.10/tests'
       > make[3]: *** [Makefile:10472: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/gnutls-3.8.10/tests'
       > make[2]: *** [Makefile:13748: check-am] Error 2
       > make[2]: Leaving directory '/build/gnutls-3.8.10/tests'
       > make[1]: *** [Makefile:10256: check-recursive] Error 1
       > make[1]: Leaving directory '/build/gnutls-3.8.10/tests'
       > make: *** [Makefile:2920: check-recursive] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre855242.d0fc30899600`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jv32n0xzky98zyl921bbv59zir6plxrz-nixos/nixos`

### Notify maintainers

@vcunat 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440279
