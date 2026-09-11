From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: binwalk
Date: Fri, 11 Sep 2026 04:22:50 +0000
Message-ID: <562132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562132
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. ensure you are not allowing unfree packages via user configuration (e.g. envvars, etc.)
1. `nix build -f . binwalk`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
in job ‘nixpkgs.binwalk.aarch64-linux’:
error:
       … while evaluating a branch condition
         at /nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source/nixos/release-combined.nix:28:5:
           27|     set:
           28|     if builtins.isAttrs set then
             |     ^
           29|       if (set.type or "") == "derivation" then

       … while calling the 'isAttrs' builtin
         at /nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source/nixos/release-combined.nix:28:8:
           27|     set:
           28|     if builtins.isAttrs set then
             |        ^
           29|       if (set.type or "") == "derivation" then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'dumpifs-0-unstable-2020-05-07' in /nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source/pkgs/by-name/du/dumpifs/package.nix:50 because it has an unfree license (‘unfree’)

in job ‘nixpkgs.binwalk.x86_64-linux’:
error:
       … while evaluating a branch condition
         at /nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source/nixos/release-combined.nix:28:5:
           27|     set:
           28|     if builtins.isAttrs set then
             |     ^
           29|       if (set.type or "") == "derivation" then

       … while calling the 'isAttrs' builtin
         at /nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source/nixos/release-combined.nix:28:8:
           27|     set:
           28|     if builtins.isAttrs set then
             |        ^
           29|       if (set.type or "") == "derivation" then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'dumpifs-0-unstable-2020-05-07' in /nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source/pkgs/by-name/du/dumpifs/package.nix:50 because it has an unfree license (‘unfree’)
```
### Additional context

Note that this results in an eval error, thus [the latest eval](https://hydra.nixos.org/eval/1829022#tabs-errors) does not contain *binwalk* at all, instead dropping the entire job:

https://github.com/user-attachments/assets/973051a3-48ad-4798-b33d-a1e0e5dde915

The log output above is taken from the *Evaluation Errors* tab instead.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-bce6588
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/l7rg67vxjhnkavvnamcwiivnpcvbr7aj-lix-2.96.0-dev-bce6588/share`
 - nixpkgs: `/nix/store/zc0wixbcip014978mnyq7bxsvvvl9hcz-source`

### Notify maintainers

@k0ral @felbinger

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562132
