From: "Sejder" <Sejder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mistral-vibe
Date: Sat, 26 Sep 2026 18:38:25 +0000
Message-ID: <567218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567218
X-GitHub-Login: Sejder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing the install_test phase it tries to run bash which it cannot find and so the tests fail, and the package doesnt build

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/36bebc5639fd#mistral-vibe

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir  - FileNotFoundError: [Errno 2] No such file or directory: 'bash'
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: 'bash'
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: 'bash'
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: 'bash'
===== 5 failed, 10480 passed, 239 skipped, 98 warnings in 69.48s =====
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.05 (Yarara), 26.05.20260925.f5c082a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/mz7g35d4m7d69sy6vc4iw6r11zp47fi3-source`

### Notify maintainers

@GaetanLepage @shikanime @mana-byte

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
GitHub: https://github.com/NixOS/nixpkgs/issues/567218
