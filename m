From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffoscope
Date: Sat, 27 Jun 2026 04:49:49 +0000
Message-ID: <535901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535901
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A diffoscope`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/333219392

### Relevant log output
```console
=================================== FAILURES ===================================
________________________________ test_metadata _________________________________

differences = [<Difference zipinfo {} -- zipinfo {} []>, <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>, <Difference dir/text -- dir/text []>]

    @skip_unless_tools_exist("zipinfo", "zipdetails")
    @skip_unless_tool_is_at_least("zipdetails", zipdetails_version, "4.004")
    @skip_unless_tool_is_at_least("perl", io_compress_zip_version, "2.212")
    def test_metadata(differences):
        assert_diff(differences[0], "zip_zipinfo_expected_diff")
>       assert_diff(differences[1], "zip_zipdetails_expected_diff")

tests/comparators/test_zip.py:88: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

difference = <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>
filename = 'zip_zipdetails_expected_diff'

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
>       assert seen == expected
               ^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/data.py:64: AssertionError
______________________________ test_extra_fields _______________________________

differences2 = [<Difference bsdtar -tvf {} -- bsdtar -tvf {} []>, <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>]

    @skip_unless_tools_exist("zipinfo", "bsdtar", "zipdetails")
    @skip_unless_tool_is_at_least("perl", io_compress_zip_version, "2.212")
    def test_extra_fields(differences2):
        assert_diff(differences2[0], "zip_bsdtar_expected_diff")
>       assert_diff(differences2[1], "zip2_zipdetails_expected_diff")

tests/comparators/test_zip.py:102: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

difference = <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>
filename = 'zip2_zipdetails_expected_diff'

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
>       assert seen == expected
               ^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/data.py:64: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_zip.py::test_metadata - AssertionError
FAILED tests/comparators/test_zip.py::test_extra_fields - AssertionError
= 2 failed, 745 passed, 33 skipped, 6 deselected, 1 xfailed, 2 xpassed in 57.32s =
error: Cannot build '/nix/store/r73k5wscgdxfjjghk60xyc2y3xiyysvm-diffoscope-321.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7437kv1i40ragcx3zri8nw1c7wlspd39-diffoscope-321-man
         /nix/store/baq6c9jha6kwysss2m0r9d4pll3ir0n2-diffoscope-321
         /nix/store/l6jk4sglv6fr0p1j2s07lpwgwi27csr1-diffoscope-321-dist
       Last 25 log lines:
       >     @skip_unless_tool_is_at_least("perl", io_compress_zip_version, "2.212")
       >     def test_extra_fields(differences2):
       >         assert_diff(differences2[0], "zip_bsdtar_expected_diff")
       > >       assert_diff(differences2[1], "zip2_zipdetails_expected_diff")
       >
       > tests/comparators/test_zip.py:102:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > difference = <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>
       > filename = 'zip2_zipdetails_expected_diff'
       >
       >     def assert_diff(difference, filename):
       >         # Assign seen and expected values to local variables to improve contextual
       >         # information in failed tests.
       >         seen = difference.unified_diff
       >         expected = get_data(filename)
       > >       assert seen == expected
       >                ^^^^^^^^^^^^^^^^
       > E       AssertionError
       >
       > tests/utils/data.py:64: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/comparators/test_zip.py::test_metadata - AssertionError
       > FAILED tests/comparators/test_zip.py::test_extra_fields - AssertionError
       > = 2 failed, 745 passed, 33 skipped, 6 deselected, 1 xfailed, 2 xpassed in 57.32s =
       For full logs, run:
         nix log /nix/store/r73k5wscgdxfjjghk60xyc2y3xiyysvm-diffoscope-321.drv
```
### Additional context

Same thing happens on 26.05. Last working commit is a0374025a863d007d98e3297f6aa46cc3141c2f0.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `not found`

### Notify maintainers

@danielfullmer @mdaniels5757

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535901
