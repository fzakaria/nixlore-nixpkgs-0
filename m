From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gsl
Date: Thu, 25 Dec 2025 20:02:51 +0000
Message-ID: <474185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474185
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

march mtune build of gsl on zen4

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/c9anhq6afmf1pxb934w76ns00ppsaf04-gsl-2.8.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/6gk5yldzjjisda94zqa2r9vyvqkz5nid-gsl-2.8
         /nix/store/h01032wllhn90dm79b57l9750f48n3q3-gsl-2.8-dev
       Last 25 log lines:
       > ==========
       >
       > FAIL: cholesky_invert unscaled hilbert (  4,  4)[0,2]: 2.55795384873636067e-13                        0
       >  (2.55795384873636067e-13 observed vs 0 expected) [28259614]
       >
       > ============================================================================
       > Testsuite summary for gsl 2.8
       > ============================================================================
       > # TOTAL: 1
       > # PASS:  0
       > # SKIP:  0
       > # XFAIL: 0
       > # FAIL:  1
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See linalg/test-suite.log
       > ============================================================================
       > make[3]: *** [Makefile:813: test-suite.log] Error 1
       > make[3]: Leaving directory '/build/gsl-2.8/linalg'
       > make[2]: *** [Makefile:921: check-TESTS] Error 2
       > make[2]: Leaving directory '/build/gsl-2.8/linalg'
       > make[1]: *** [Makefile:994: check-am] Error 2
       > make[1]: Leaving directory '/build/gsl-2.8/linalg'
       > make: *** [Makefile:988: check-recursive] Error 1
       For full logs, run:
         nix log /nix/store/c9anhq6afmf1pxb934w76ns00ppsaf04-gsl-2.8.drv
```

### Additional context

The reason I opened a issue with nixpkgs rather than gnu is because theres already a mitigation in nixpkgs.

https://github.com/NixOS/nixpkgs/blob/76701a179d3a98b07653e2b0409847499b2a07d3/pkgs/by-name/gs/gsl/package.nix#L45

Maybe I set my config wrong? 

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251220.b3aad46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/474185
