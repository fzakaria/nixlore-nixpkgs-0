From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: elfutils: `run-sysroot.sh` fails
Date: Thu, 04 Dec 2025 16:27:52 +0000
Message-ID: <467866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467866
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

when building the 25.11 elfutils in an old nix VM, the `run-sysroot.sh` test fails.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314825035

### Relevant log output
```console
/build/elfustils-0.194/src/stack: dwfl_thread_getframes tid 431185 at 0x65736d2f656d6f67 in <unknown>: No DWARF information found
FAIL run-sysroot.sh (exit status: 1)
```
### Additional context

I'm not sure the missing DWARF information is the root cause of the failure, as `run-backtrace-dwarf.sh` does pass.

### System metadata

system: x86_64-linux
host os: Linux 5.4.33, NixOS, 20.03.1405 (Markhor)
multi-user: yes
sandbox: yes

### Notify maintainers

@r-burns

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467866
