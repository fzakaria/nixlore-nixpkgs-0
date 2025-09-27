From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffoscope
Date: Sat, 27 Sep 2025 15:52:35 +0000
Message-ID: <446683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446683
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

1. Check out `nixos-25.05` (`25e53aa156d47bad5082ff7618f5feb1f5e02d01`)
2. Build diffoscope. Eg: `nix-build -A diffoscope`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307722716

### Relevant log output
```console
=================================== FAILURES ===================================
__________________________________ test_diff ___________________________________

differences = [<Difference ukify inspect {} -- ukify inspect {} []>]

    @skip_unless_tools_exist("objdump")
    @skip_unless_tools_exist("ukify")
    def test_diff(differences):
>       assert_diff(differences[0], "uki_expected_diff")

tests/comparators/test_uki.py:81: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

difference = <Difference ukify inspect {} -- ukify inspect {} []>
filename = 'uki_expected_diff'

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
>       assert seen == expected
E       AssertionError

tests/utils/data.py:64: AssertionError
---------------------------- Captured stderr setup -----------------------------
/build/pytest-of-nixbld/pytest-0/test_diff2/linux1 is not a valid PE file and cannot be decompressed either
/build/pytest-of-nixbld/pytest-0/test_diff2/linux1 is not a valid PE file, not extracting SBAT section.
.linux in /build/diffoscope-295/tests/data/dummyx64.efi.stub is not a valid PE, ignoring
Wrote unsigned linux1.unsigned.efi
/build/pytest-of-nixbld/pytest-0/test_diff2/linux2 is not a valid PE file and cannot be decompressed either
/build/pytest-of-nixbld/pytest-0/test_diff2/linux2 is not a valid PE file, not extracting SBAT section.
.linux in /build/diffoscope-295/tests/data/dummyx64.efi.stub is not a valid PE, ignoring
Wrote unsigned linux2.unsigned.efi
=========================== short test summary info ============================
FAILED tests/comparators/test_uki.py::test_diff - AssertionError
= 1 failed, 728 passed, 39 skipped, 6 deselected, 1 xfailed, 2 xpassed in 187.85s (0:03:07) =
error: builder for '/nix/store/ylrpwhqzjxa7pd5a19niw6jxkhmr9gxc-diffoscope-295.drv' failed with exit code 1;
       last 25 log lines:
       >
       > difference = <Difference ukify inspect {} -- ukify inspect {} []>
       > filename = 'uki_expected_diff'
       >
       >     def assert_diff(difference, filename):
       >         # Assign seen and expected values to local variables to improve contextual
       >         # information in failed tests.
       >         seen = difference.unified_diff
       >         expected = get_data(filename)
       > >       assert seen == expected
       > E       AssertionError
       >
       > tests/utils/data.py:64: AssertionError
       > ---------------------------- Captured stderr setup -----------------------------
       > /build/pytest-of-nixbld/pytest-0/test_diff2/linux1 is not a valid PE file and cannot be decompressed either
       > /build/pytest-of-nixbld/pytest-0/test_diff2/linux1 is not a valid PE file, not extracting SBAT section.
       > .linux in /build/diffoscope-295/tests/data/dummyx64.efi.stub is not a valid PE, ignoring
       > Wrote unsigned linux1.unsigned.efi
       > /build/pytest-of-nixbld/pytest-0/test_diff2/linux2 is not a valid PE file and cannot be decompressed either
       > /build/pytest-of-nixbld/pytest-0/test_diff2/linux2 is not a valid PE file, not extracting SBAT section.
       > .linux in /build/diffoscope-295/tests/data/dummyx64.efi.stub is not a valid PE, ignoring
       > Wrote unsigned linux2.unsigned.efi
       > =========================== short test summary info ============================
       > FAILED tests/comparators/test_uki.py::test_diff - AssertionError
       > = 1 failed, 728 passed, 39 skipped, 6 deselected, 1 xfailed, 2 xpassed in 187.85s (0:03:07) =
```
### Additional context

It's not broken in nixos-unstable. I'm guessing some backport wasn't tested well enough.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250926.b1a57b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/home/ivan/nixops/aij/unstable`

### Notify maintainers

@dezgeg  @danielfullmer @RaitoBezarius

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446683
