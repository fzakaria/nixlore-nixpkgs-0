From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.pyopenjtalk-plus.x86_64-linux
Date: Tue, 20 Oct 2026 15:14:03 +0000
Message-ID: <576442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576442
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Upgrade nix flakes
2. Rebuild OS
3. Build failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350008551

### Relevant log output

```console
tests/test_openjtalk.py .s.s..s.s....                                    [ 14%]
tests/test_phoneme_mapping.py .......................................... [ 16%]
........................................................................ [ 20%]
........................................................................ [ 25%]
..........                                                               [ 25%]
tests/test_postprocessing.py ........................................... [ 28%]
..                                                                       [ 28%]
tests/test_pyopenjtalk_dictionary.py ................................... [ 30%]
........................................................................ [ 34%]
........................................................................ [ 38%]
........................................................................ [ 43%]
.................ss..ssssssssss......................................... [ 47%]
........................................................................ [ 51%]
........................................................................ [ 55%]
........................................................................ [ 60%]
........................................................................ [ 64%]
........................................................................ [ 68%]
........................................................................ [ 72%]
....................................................                     [ 75%]
tests/test_sudachi_suffix_reading.py .....                               [ 76%]
tests/test_tsqyomi.py .................................................. [ 79%]
..................................................                       [ 82%]
tests/test_tsqyomi_regression.py ....................................... [ 84%]
........................................................................ [ 88%]
........................................................................ [ 92%]
........................................................................ [ 97%]
...................................                                      [ 99%]
tests/test_user_dictionary.py .............                              [100%]

=================================== FAILURES ===================================
_______ test_run_njd_from_mecab_invalid_input_should_not_break_next_call _______

    def test_run_njd_from_mecab_invalid_input_should_not_break_next_call():
        valid_mecab_features = pyopenjtalk.run_mecab("こんにちは")
        invalid_mecab_features = copy.deepcopy(valid_mecab_features)
        invalid_mecab_features[0] = 123  # type: ignore[assignment]
    
>       with pytest.raises(TypeError, match="must be str"):
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: Regex pattern did not match.
E         Expected regex: 'must be str'
E         Actual message: 'Expected str, got int'

tests/test_frontend.py:775: AssertionError
=========================== short test summary info ============================
FAILED tests/test_frontend.py::test_run_njd_from_mecab_invalid_input_should_not_break_next_call - AssertionError: Regex pattern did not match.
================= 1 failed, 1678 passed, 16 skipped in 10.30s ==================

done!
```

### Additional context

_No response_

### System metadata

[560360] piper-tts: 1.7.0 -> 1.8.0; enable tests
Merged 44 days 14 hours 37 minutes and 44 seconds ago (2026-09-06T00:30:23+00:00), 34 minutes and 58 seconds after creation, into branch 'master'.
staging: ✅
staging-next: ✅
master: ✅
nixpkgs-unstable: ✅
nixos-unstable-small: ✅
nixos-unstable: ✅
01:12:36 ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576442
