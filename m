From: "Cr0w0chka" <Cr0w0chka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: unity-test
Date: Mon, 17 Nov 2025 14:20:24 +0000
Message-ID: <462587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462587
X-GitHub-Login: Cr0w0chka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Rebuild system with: "sudo darwin-rebuild switch --flake .#cr0w0"

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313821273

### Relevant log output

```console
error: builder for '/nix/store/i51gsn9cv97h7yh41qgpgznp4gsxh0zx-unity-test-2.6.1.drv' failed with exit code 2;
       last 25 log lines:
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/unity.h:377:100: note: expanded from macro 'TEST_ASSERT_EACH_EQUAL_DOUBLE'
       >   377 | #define TEST_ASSERT_EACH_EQUAL_DOUBLE(expected, actual, num_elements)                              UNITY_TEST_ASSERT_EACH_EQUAL_DOUBLE((expected), (actual), (num_elements), __LINE__, NULL)
       >       |                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/unity_internals.h:1167:144: note: expanded from macro 'UNITY_TEST_ASSERT_EACH_EQUAL_DOUBLE'
       >  1167 | #define UNITY_TEST_ASSERT_EACH_EQUAL_DOUBLE(expected, actual, num_elements, line, message)       UnityAssertWithinDoubleArray((UNITY_DOUBLE)0, UnityDoubleToPtr(expected), (const UNITY_DOUBLE*)(actual), (UNITY_UINT32)(num_elements), (message), (UNITY_LINE_TYPE)(line), UNITY_ARRAY_TO_VAL)
       >       |                                                                                                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/unity_internals.h:742:75: note: passing argument to parameter 'expected' here
       >   742 |                                   UNITY_PTR_ATTRIBUTE const UNITY_DOUBLE* expected,
       >       |                                                                           ^
       > tests/test_unity_doubles.c:1208:5: error: implicit conversion when passing 'const void *' to parameter of type 'const UNITY_DOUBLE *' (aka 'const double *') is not permitted in C++ [-Werror,-Wimplicit-void-ptr-cast]
       >  1208 |     TEST_ASSERT_EACH_EQUAL_DOUBLE(0.0, p0, 0);
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/unity.h:377:100: note: expanded from macro 'TEST_ASSERT_EACH_EQUAL_DOUBLE'
       >   377 | #define TEST_ASSERT_EACH_EQUAL_DOUBLE(expected, actual, num_elements)                              UNITY_TEST_ASSERT_EACH_EQUAL_DOUBLE((expected), (actual), (num_elements), __LINE__, NULL)
       >       |                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/unity_internals.h:1167:144: note: expanded from macro 'UNITY_TEST_ASSERT_EACH_EQUAL_DOUBLE'
       >  1167 | #define UNITY_TEST_ASSERT_EACH_EQUAL_DOUBLE(expected, actual, num_elements, line, message)       UnityAssertWithinDoubleArray((UNITY_DOUBLE)0, UnityDoubleToPtr(expected), (const UNITY_DOUBLE*)(actual), (UNITY_UINT32)(num_elements), (message), (UNITY_LINE_TYPE)(line), UNITY_ARRAY_TO_VAL)
       >       |                                                                                                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/unity_internals.h:742:75: note: passing argument to parameter 'expected' here
       >   742 |                                   UNITY_PTR_ATTRIBUTE const UNITY_DOUBLE* expected,
       >       |                                                                           ^
       > 15 errors generated.
       > make: *** [Makefile:112: test] Fehler 1
       > make: Verzeichnis „/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test“ wird verlassen
       For full logs, run:
         nix-store -l /nix/store/i51gsn9cv97h7yh41qgpgznp4gsxh0zx-unity-test-2.6.1.drv
error: 1 dependencies of derivation '/nix/store/p8q8i098qisa7gfxhkyjplr1hmkq94zm-remove-fetchcontent-usage.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gkx5mnzla2yz447dvz8ys23hz8kp448g-iniparser-4.2.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6wxh2gcahs9mvi7n12ywag4827kkk419-cava-0.10.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d0hx0jgl6ima5dk2pk4br8sycps78365-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/64aknjgww7mgaim3r1f7fpx4rwckxarw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/37cxl7b4kwlp4bacfbcq8fjjvq99r6j8-darwin-system-25.11.973db96.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/amab8crkp25ncy8q6qxvi9jrws3ak63d-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462587
