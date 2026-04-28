From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/varnish: missing RLIMIT_MEMLOCK for Varnish VSM
Date: Tue, 28 Apr 2026 13:33:31 +0000
Message-ID: <514422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514422
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Varnish cache outputs `Warning: mlock() of VSM failed` in the logs (journalctl)  since it requieres a bigger `RLIMIT_MEMLOCK` limit, NixOS default seems to be 8192 (from `ulimit -l` command), the recommended way to fix it is to use and set `LimitMEMLOCK = "infinity"` into it systemd service.

https://vinyl-cache.org/docs/trunk/reference/vsm.html#warning-mlock-of-vsm-failed

### Steps to reproduce

1. Enable varnish cache
2. See warning in the logs

### Expected behaviour

There should be no warning

### Screenshots

https://github.com/user-attachments/assets/2247d01f-f3af-43f2-ae16-2857b1d9be65

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.21, NixOS, 25.11 (Xantusia), 25.11.20260410.54170c5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `not found`

### Notify maintainers

@ctheune @dpausp @frlan @leona-ya @osnyx

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514422
