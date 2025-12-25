From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: folly
Date: Thu, 25 Dec 2025 21:14:16 +0000
Message-ID: <474194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474194
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

march mtune zen4 build

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/4bpcqbhblnz5gz8xpvxh8zas6kkk3qf0-folly-2025.10.13.00.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/026g5jj2wpzjl958m7izrshgpd4a3wcq-folly-2025.10.13.00
         /nix/store/isz5k7h18ad5psb98appr512gyhdv5q6-folly-2025.10.13.00-dev
       Last 25 log lines:
       > 3543/3546 Test #3066: spin_lock_test.SpinLock.Correctness ......................................................................................   Passed   55.47 sec
       > 3544/3546 Test #1207: futures_retrying_test.RetryingTest.largeRetries ..........................................................................***Timeout 119.96 sec
       > Note: Google Test filter = RetryingTest.largeRetries
       > [==========] Running 1 test from 1 test suite.
       > [----------] Global test environment set-up.
       > [----------] 1 test from RetryingTest
       > [ RUN      ] RetryingTest.largeRetries
       >
       > 3545/3546 Test #2789: futex_test.Futex.basicLive ...............................................................................................   Passed   78.40 sec
       > 3546/3546 Test #2790: futex_test.Futex.basicEmulated ...........................................................................................   Passed   86.24 sec
       >
       > 99% tests passed, 2 tests failed out of 3544
       >
       > Total Test time (real) = 181.22 sec
       >
       > The following tests did not run:
       >       15 - algorithm_simd_contains_test.ContainsTestSpeicalCases.AsanShouldDetectInvalidRange (Skipped)
       >      1397 - gen_base_test.Gen.Guardthroughbuffers (Disabled)
       >         2360 - atomic_unordered_map_test.AtomicUnorderedInsertMap.MegaMap (Disabled)
       >    2650 - fbstring_test.FBString.testFixedBugsD4355440 (Skipped)
       > 
       > The following tests FAILED:
       >      1207 - futures_retrying_test.RetryingTest.largeRetries (Timeout)
       >        2794 - glog_test.LogEveryMs.basic (Failed)
       > Errors while running CTest
       For full logs, run:
         nix log /nix/store/4bpcqbhblnz5gz8xpvxh8zas6kkk3qf0-folly-2025.10.13.00.drv
```

### Additional context

Tests failing, just disable them.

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

 @pierreis @emilazy @techknowlogick @lf-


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
GitHub: https://github.com/NixOS/nixpkgs/issues/474194
