From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: barman
Date: Fri, 18 Sep 2026 02:30:49 +0000
Message-ID: <564411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564411
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
# on darwin system
nix build github:nixos/nixpkgs/6cb9321d12ab3e602726fc8a1004d327d05f1be0#barman
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345232548/step/3/log

### Relevant log output

```console
if cmd_ret != 0:
>           raise FsOperationFailed(
                "Failed to get file mode for %s: %s" % (path, self.internal_cmd.err)
            )
E           barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/var/nix/builds/nix-73075-1124497890/pytest-of-_nixbld1/pytest-0/test_get_path_device_number0/some_dir: stat: cannot read file system information for '%d': No such file or directory

barman/fs.py:442: FsOperationFailed
...
=========================== short test summary info ============================
FAILED tests/test_fs.py::TestUnixLocalCommand::test_get_path_device_number - barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/var/n...
==== 1 failed, 3009 passed, 1 skipped, 14 deselected, 21 warnings in 40.29s ====
```

### Additional context

* only occurs on darwin based systems (macOS)
* barman needs to be patched so that it doesn't rely on `stat` that is packaged with darwin systems

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/564411
