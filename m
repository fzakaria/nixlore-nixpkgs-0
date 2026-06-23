From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.exiv2`
Date: Tue, 23 Jun 2026 08:34:23 +0000
Message-ID: <534518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534518
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

```bash
nix build nixpkgs#legacyPackages.i686-linux.exiv2
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
)
    ^
AssertionError: 'Exif[51 chars]  1  Unknown Lens (748)\n' != 'Exif[51 chars]  1  Canon EF 100-400mm f/4.5-5.6L IS II USM +[52 chars]4x\n'
- Exif.CanonCs.LensType                        Short       1  Unknown Lens (748)
+ Exif.CanonCs.LensType                        Short       1  Canon EF 100-400mm f/4.5-5.6L IS II USM + 1.4x *OR* Tamron 100-400mm f/4.5-6.3 Di VC USD + 1.4x
 : Standard output does not match

======================================================================
FAIL: test_run (system_tests.canon_lenses.748_Tamron 100-400mm f/4.5-6.3 Di VC USD + 1.4x.test_run)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/system_tests.py", line 653, in test_run
    self.compare_stdout(i, command, processed_stdout, stdout)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tests/system_tests.py", line 766, in compare_stdout
    self._compare_output(
    ~~~~~~~~~~~~~~~~~~~~^
        i, command, expected_stdout, got_stdout,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        msg="Standard output does not match"
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/build/source/tests/system_tests.py", line 745, in _compare_output
    self.assertMultiLineEqual(
    ~~~~~~~~~~~~~~~~~~~~~~~~~^
        expected, got, msg=msg
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
AssertionError: 'Exif[51 chars]  1  Unknown Lens (748)\n' != 'Exif[51 chars]  1  Canon EF 100-400mm f/4.5-5.6L IS II USM +[52 chars]4x\n'
- Exif.CanonCs.LensType                        Short       1  Unknown Lens (748)
+ Exif.CanonCs.LensType                        Short       1  Canon EF 100-400mm f/4.5-5.6L IS II USM + 1.4x *OR* Tamron 100-400mm f/4.5-6.3 Di VC USD + 1.4x
 : Standard output does not match

----------------------------------------------------------------------
Ran 532 tests in 11.972s

FAILED (failures=28)


80% tests passed, 1 tests failed out of 5

Total Test time (real) =  13.80 sec

The following tests FAILED:
          2 - lensTests (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```

### Additional context

[id4v3g5nj9yw89407m2mldb4fkk9fs2z-exiv2-0.28.8.drv](https://github.com/user-attachments/files/29242554/id4v3g5nj9yw89407m2mldb4fkk9fs2z-exiv2-0.28.8.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@wegank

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534518
