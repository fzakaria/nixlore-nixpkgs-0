From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.calcmysky`
Date: Sat, 20 Jun 2026 13:15:37 +0000
Message-ID: <533620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533620
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```bash
nix build nixpkgs#legacyPackages.i686-linux.calcmysky
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
9: Test command: /build/source/build/tests/test-Fourier-interpolation "fractional upsampling" "odd"
9: Working Directory: /build/source/build/tests
9: Test timeout computed to be: 10000000
test 10
      Start 10: Fourier interpolation, even-length input, fractional upsampling

10: Test command: /build/source/build/tests/test-Fourier-interpolation "fractional upsampling" "even"
10: Working Directory: /build/source/build/tests
10: Test timeout computed to be: 10000000
 7/12 Test  #7: Fourier interpolation,  odd-length input, integral upsampling .......   Passed    0.01 sec
 8/12 Test  #8: Fourier interpolation, even-length input, integral upsampling .......   Passed    0.01 sec
test 11
      Start 11: Spline interpolation

11: Test command: /build/source/build/tests/test-Spline-interpolation
11: Working Directory: /build/source/build/tests
11: Test timeout computed to be: 10000000
test 12
      Start 12: Catching exceptions from libShowMySky

12: Test command: /build/source/build/tests/test-exception-catch
12: Working Directory: /build/source/build/tests
12: Test timeout computed to be: 10000000
11: /build/source/tests/test-Spline-interpolation.cpp:67: test failed: sample at x=-4.18614 (k=5) differs from reference by -1.21836e-10, which is more than 1.2e-10
11: 
 9/12 Test  #9: Fourier interpolation,  odd-length input, fractional upsampling .....   Passed    0.01 sec
10/12 Test #10: Fourier interpolation, even-length input, fractional upsampling .....   Passed    0.01 sec
11/12 Test #11: Spline interpolation ................................................***Failed    0.01 sec
/build/source/tests/test-Spline-interpolation.cpp:67: test failed: sample at x=-4.18614 (k=5) differs from reference by -1.21836e-10, which is more than 1.2e-10


12: Caught expected exception: Error loading data: Failed to open atmosphere description file: No such file or directory
12/12 Test #12: Catching exceptions from libShowMySky ...............................   Passed    0.03 sec

92% tests passed, 1 tests failed out of 12

Total Test time (real) =   0.09 sec

The following tests FAILED:
         11 - Spline interpolation (Failed)
Errors while running CTest
make[3]: *** [tests/CMakeFiles/check.dir/build.make:70: tests/CMakeFiles/check] Error 8
make[3]: Leaving directory '/build/source/build'
make[2]: *** [CMakeFiles/Makefile2:870: tests/CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory '/build/source/build'
make[1]: *** [CMakeFiles/Makefile2:877: tests/CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:439: check] Error 2
```

### Additional context

[7hx4r9cm22d7r8qwkh8pqy97islsqm7c-calcmysky-0.4.0.drv](https://github.com/user-attachments/files/29161421/7hx4r9cm22d7r8qwkh8pqy97islsqm7c-calcmysky-0.4.0.log)

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

### Notify maintainers

@NickCao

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533620
