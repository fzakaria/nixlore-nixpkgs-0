From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Wed, 26 Aug 2026 07:47:56 +0000
Message-ID: <556667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556667
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the `sage` package. The `sage-tests` dependency fails on several tests.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343093327

### Relevant log output

```console
**********************************************************************
File "/nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/sage/rings/polynomial/groebner_fan.py", line 1152, in sage.rings.polynomial.groebner_fan.GroebnerFan.buchberger
Failed example:
    G.buchberger()
Expected:
    [-z^3 + y^2, -z^3 + x]
Got:
    [-z^3 + x, -z^3 + y^2]
**********************************************************************

6 items had failures:
   1 of   5 in sage.rings.polynomial.groebner_fan.GroebnerFan.Iterator
   1 of   4 in sage.rings.polynomial.groebner_fan.GroebnerFan.__getitem__
   1 of   4 in sage.rings.polynomial.groebner_fan.GroebnerFan.buchberger
   4 of  11 in sage.rings.polynomial.groebner_fan.GroebnerFan.reduced_groebner_bases
   2 of  24 in sage.rings.polynomial.groebner_fan.GroebnerFan.str
   1 of   4 in sage.rings.polynomial.groebner_fan.ReducedGroebnerBasis.ideal
    [357 tests, 10 failures, 11.68s wall]

----------------------------------------------------------------------
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/doc/de/tutorial/tour_advanced.rst  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/doc/en/tutorial/tour_advanced.rst  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/doc/fr/tutorial/tour_advanced.rst  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/doc/ja/tutorial/tour_advanced.rst  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/doc/pt/tutorial/tour_advanced.rst  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/doc/ru/tutorial/tour_advanced.rst  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/doc/zh/tutorial/tour_advanced.rst  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/sage/interfaces/gfan.py  # 1 doctest failed
../nix/store/nsijr526v4nvhhv1q4pcfqkwnnzvwpzw-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=212728388424213235361943717731739066212 /nix/store/rsw5wr2a6biksh6ic7hyb38iypshg9y9-sage-src-10.9/src/sage/rings/polynomial/groebner_fan.py  # 10 doctests failed
----------------------------------------------------------------------
```

### Additional context

There are 18 doctest failures across nine files. They all appear to be textual ordering differences in Gröbner basis output (like the one I reported above). The mathematical results otherwise appear equivalent.

I think this is distinct from #541414 and it appears to have been introduced by #554108, which updated `gfan` from 0.7 to 0.8beta.

As a limited regression check, I reran only:
```
nix-build --no-out-link -E '
  with import ./. {};
  sage.tests.override {
    files = [
      "src/sage/interfaces/gfan.py"
      "src/sage/rings/polynomial/groebner_fan.py"
      "src/doc/en/tutorial/tour_advanced.rst"
    ];
  }'
```

The tests fail at the current revision but pass at the first parent of #554108.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260816.e5bdc4a`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- nixpkgs: `/nix/store/sq9916jrhr3f0sgj37v09zjsr6hi7ss7-source`

### Notify maintainers

@7c6f434c @collares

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556667
