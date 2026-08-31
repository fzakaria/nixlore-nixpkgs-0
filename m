From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flashrom (aarch64-linux)
Date: Mon, 31 Aug 2026 08:55:50 +0000
Message-ID: <558302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558302
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the `flashrom` package on `aarch64-linux`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344085100

### Relevant log output
```console
flashrom> [ RUN      ] write_chip_bad_status_test
flashrom> Creating layout with one included region... done
flashrom> Dummyflasher initialising with param=""... done
flashrom> flashrom_image_write called: [  ERROR   ] --- -3 != 4
flashrom> [   LINE   ] --- ../tests/chip.c:837: error: Failure!
flashrom> [  FAILED  ] write_chip_bad_status_test
flashrom> [==========] chip.c tests: 18 test(s) run.
flashrom> [  PASSED  ] 17 test(s).
flashrom> [  FAILED  ] chip.c tests: 1 test(s), listed below:
flashrom> [  FAILED  ] write_chip_bad_status_test
flashrom> 
flashrom>  1 FAILED TEST(S)
flashrom> Blocks allocated...
flashrom> ../layout.c:414: note: block 0x5555e6d980 allocated here
flashrom> ../layout.c:427: note: block 0x5555e6d8d0 allocated here
flashrom> ../tests/tests.c:29: note: block 0x5555e6d5c0 allocated here
flashrom> ../programmers/dummyflasher.c:1393: note: block 0x5555e6d070 allocated here
flashrom> ../tests/chip.c:833: note: block 0x5555e6ecf0 allocated here
flashrom> ERROR: cmocka_group_tests leaked 5 block(s)
flashrom> 
flashrom> 
flashrom> 
flashrom> Summary of Failures:
flashrom> 
flashrom> 2/2 flashrom:cmocka test flashrom  FAIL           10.54s   exit status 1
flashrom> 
flashrom> Ok:                1
flashrom> Fail:              1
flashrom>
```
### Additional context

The exact nature of the failure doesn't seem to be completely reproducible: the log I posted for my machine lists `1 FAILED TEST(S)` while Hydra reports two.

Probably caused by version bump https://github.com/NixOS/nixpkgs/pull/557217 .

### System metadata

error: attribute 'currentSystem' missing
       at «string»:1:1:
            1| builtins.currentSystem
             | ^
 - system: `0` <--- I have `pure-eval = true;` set.
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `not found`

### Notify maintainers

@fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558302
