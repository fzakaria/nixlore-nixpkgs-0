From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bumblebee-status
Date: Sun, 13 Sep 2026 16:53:05 +0000
Message-ID: <562948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562948
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A bumblebee-status

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345079641

### Relevant log output
```console
See Hydra logs for complete:
=================================== FAILURES ===================================
[31m[1m_______________________________ test_load_module _______________________________[0m

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_load_module[39;49;00m():[90m[39;49;00m
>       [96m__import__[39;49;00m([33m"[39;49;00m[33mmodules.contrib.zpool[39;49;00m[33m"[39;49;00m)[90m[39;49;00m

[1m[31mtests/modules/contrib/test_blugon.py[0m:2: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    [0m[33m"""Displays info about zpools present on the system[39;49;00m
    [33m[39;49;00m
    [33mRequires the following executable:[39;49;00m
    [33m    * sudo (if `zpool.sudo` is explicitly set to `true`)[39;49;00m
    [33m[39;49;00m
    [33mParameters:[39;49;00m
    [33m   * zpool.list: Comma-separated list of zpools to display info for. If empty, info for all zpools[39;49;00m
    [33m     is displayed. (Default: '')[39;49;00m
    [33m   * zpool.format: Format string, tags {name}, {used}, {left}, {size}, {percentfree}, {percentuse},[39;49;00m
    [33m     {status}, {shortstatus}, {fragpercent}, {deduppercent} are supported.[39;49;00m
    [33m     (Default: '{name} {used}/{size} ({percentfree}%)')[39;49;00m
    [33m   * zpool.showio: Show also widgets detailing current read and write I/O (Default: true)[39;49;00m
    [33m   * zpool.ioformat: Format string for I/O widget, tags {ops} (operations per seconds) and {band}[39;49;00m
    [33m     (bandwidth) are supported. (Default: '{band}')[39;49;00m
    [33m   * zpool.warnfree: Warn if free space is below this percentage (Default: 10)[39;49;00m
    [33m   * zpool.sudo: Use sudo when calling the `zpool` binary. (Default: false)[39;49;00m
    [33m[39;49;00m
    [33mOption `zpool.sudo` is intended for Linux users using zfsonlinux older than 0.7.0: In pre-0.7.0[39;49;00m
    [33mreleases of zfsonlinux regular users couldn't invoke even informative commands such as[39;49;00m
    [33m`zpool list`. If this option is true, command `zpool list` is invoked with sudo. If this option[39;49;00m
    [33mis used, the following (or ekvivalent) must be added to the `sudoers(5)`:[39;49;00m
    [33m[39;49;00m
    [33m[39;49;00m
    [33m<username/ALL> ALL = (root) NOPASSWD: /usr/bin/zpool list[39;49;00m
    [33m[39;49;00m
    [33m[39;49;00m
    [33mBe aware of security implications of doing this![39;49;00m
    [33m[39;49;00m
    [33mcontributed by `adam-dej <https://github.com/adam-dej>`_ - many thanks![39;49;00m
    [33m"""[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
    [94mimport[39;49;00m[90m [39;49;00m[04m[96mtime[39;49;00m[90m[39;49;00m
    [94mimport[39;49;00m[90m [39;49;00m[04m[96mlogging[39;49;00m[90m[39;49;00m
>   [94mfrom[39;49;00m[90m [39;49;00m[04m[96mpkg_resources[39;49;00m[90m [39;49;00m[94mimport[39;49;00m parse_version[90m[39;49;00m
[1m[31mE   ModuleNotFoundError: No module named 'pkg_resources'[0m

[1m[31mbumblebee_status/modules/contrib/zpool.py[0m:34: ModuleNotFoundError
[33m=============================== warnings summary ===============================[0m
tests/core/test_config.py::test_list_output
tests/core/test_config.py::test_list_output
  <unknown>:77: SyntaxWarning: "\d" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\d"? A raw string is also an option.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/modules/contrib/test_blugon.py::[1mtest_load_module[0m - ModuleNotFoundError: No module named 'pkg_resources'
[31m===== [31m[1m1 failed[0m, [32m310 passed[0m, [33m25 skipped[0m, [33m4 deselected[0m, [33m2 warnings[0m[31m in 20.34s[0m[31m =====[0m
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@jamerrq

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562948
