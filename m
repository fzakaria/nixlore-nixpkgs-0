From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kubo: Flake check from x86 machine for arm system fails with: error, Reason: required system or feature not available
Date: Thu, 01 Jan 2026 19:23:09 +0000
Message-ID: <475997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475997
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When evaluating the kubo nix module set up for an `aarch64-linux` machine from a `x86_64-linux` machine, it tries to generate aarch64 code, and thus refuses to evaluate from the `x86_64-linux` machine.

Shouldn't it be possible to evaluate, for example with `nix flake check` without generating platform specific code? I wonder if it's a certain binary being used that's causing a problem?

### Steps to reproduce

1. Have a flake with two hosts with different architectures. For example one `x86_64-linux` and one `aarch64-linux`
2. Add the configuration `services.kubo.enable = true;` to both systems.
3. Run `nix flake check`

### Expected behaviour

Module shouldn't try to generate platform specific code during evaluation.

### Screenshots

_No response_

### Relevant log output

[kubo_flake_check_log.txt](https://github.com/user-attachments/files/24402639/kubo_flake_check_log.txt)

### Additional context

_No response_

### System metadata

```
> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source`
```

### Notify maintainers

@Luflosi 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475997
