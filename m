From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel: `uname -a` no longer contains human readable date
Date: Wed, 09 Dec 2026 05:17:24 +0000
Message-ID: <599694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599694
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Previously, `uname -a` would print a human readable date in the output. 

```
# uname -a
Linux mantic 6.18.39 #1-NixOS SMP PREEMPT Sat Jul 18 14:53:38 UTC 2026 aarch64 GNU/Linux
```

However, since at least October 2026, `uname -a` output contains an epoch date.

```
# uname -a
Linux deepfake 6.18.66 #1-NixOS SMP PREEMPT_DYNAMIC @1796039645 x86_64 GNU/Linux
```

### Steps to reproduce

1. `uname -a` 

### Minimal reproducer

```nix

```

### Expected behaviour

`uname -a` should return human readable date, `... Mon Nov 30  at 11:54:05 UTC 2026 ...`, instead of epoch date, `... @1796039645 ...`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Previously posted question on discourse [1]. @Frontear pointed me in direction of likely cause and provided possible fix [2].

Currently, building that fix on a `x86_64-linux` machine. Will upstream fix once it's tested/confirmed.

[1] https://discourse.nixos.org/t/why-is-uname-a-output-missing-human-readable-date/81748
[2] https://github.com/NixOS/nixpkgs/pull/571141#discussion_r4851622983

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 27.05 (Axolotl), 27.05.20261203.9166c1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/rdc7skzw7mgf9mbkra1b5hy3hq3y5zya-source`

### Notify maintainers

@NixOS/linux-kernel @NixOS/security-review @emilazy @thoughtpolice 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599694
