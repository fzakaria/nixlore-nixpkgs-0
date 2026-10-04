From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swtpm when building in QEMU
Date: Sun, 04 Oct 2026 13:19:18 +0000
Message-ID: <570146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570146
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

* enable binfmt
* `nix-build "<nixpkgs>" -A swtmp --option system linux-aarch64`

It seems the build 'itself' succeeds but the tests fail

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
FAIL: test_commandline
======================

cat: /build/tmp.zzRdvUEpxp/swtpm.pid: No such file or directory
cat: /build/tmp.zzRdvUEpxp/swtpm.pid: No such file or directory
Error: pid file contains unexpected PID value.
expected: 23675
cat: /build/tmp.zzRdvUEpxp/swtpm.pid: No such file or directory
actual  : 
FAIL test_commandline (exit status: 1)

FAIL: test_ctrlchannel
======================

Error: Socket TPM did not write pidfile.
FAIL test_ctrlchannel (exit status: 1)

FAIL: test_ctrlchannel2
=======================

swtpm: seccomp_load failed with errno 125: Operation canceled
Error: Chardev TPM did not write pidfile.
FAIL test_ctrlchannel2 (exit status: 1)

FAIL: test_ctrlchannel3
=======================

Error: CMD_SET_DATAFD failed: Connecting to server at : /build/tmp.WZiXlTmrTB/sock
Sending data fd over ctrl fd...
__Exception:  (<class 'ConnectionResetError'>, ConnectionResetError(104, 'Connection >
FAIL test_ctrlchannel3 (exit status: 1)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260923.4975466`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/home/aengelen/nixpkgs`

### Notify maintainers

@baloo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570146
