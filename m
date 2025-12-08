From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/swap: enableStrictShellChecks failure
Date: Mon, 08 Dec 2025 21:13:11 +0000
Message-ID: <469102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469102
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When `systemd.enableStrictShellChecks = true;`, the swap module fails the shellcheck

### Steps to reproduce

Build with a swap device and `systemd.enableStrictShellChecks = true;`

### Expected behaviour

Successfully build

### Screenshots

N/A

### Relevant log output

```console
unit-script-mkswap-var-lib-swapfile-start> In /nix/store/5g0lqyyrshy0amskv4xzj6hljy332s6f-unit-script-mkswap-var-lib-swapfile-start/bin/mkswap-var-lib-swapfile-start line 8:
unit-script-mkswap-var-lib-swapfile-start>   if [[ $(stat -f -c %T $(dirname "$DEVICE")) == "btrfs" ]]; then
unit-script-mkswap-var-lib-swapfile-start>                         ^------------------^ SC2046 (warning): Quote this to prevent word splitting.
```

### Additional context

Problematic line is at https://github.com/NixOS/nixpkgs/blob/d9bc5c7dceb30d8d6fafa10aeb6aa8a48c218454/nixos/modules/config/swap.nix#L300


### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.20251206.d9bc5c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source`

### Notify maintainers

There is no maintainer attribute in the swap module, but I'll link to a meta issue in case anyone there is keen on fixing this: https://github.com/NixOS/nixpkgs/issues/349572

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469102
