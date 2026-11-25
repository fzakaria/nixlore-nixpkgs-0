From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualbox: evaluation error
Date: Wed, 25 Nov 2026 19:31:04 +0000
Message-ID: <593243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593243
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

> This breaks the `virtualbox-host.nix` module, which stil uses the plain `virtualbox` argument:
> 
> https://github.com/NixOS/nixpkgs/blob/6e58fd8b236d65825926fb80d080b323266b3c5c/nixos/modules/virtualisation/virtualbox-host.nix#L20-L22
> 
> ```
>        … while evaluating definitions from `/nix/store/mg2cbakykwxl3hf76ia02zv5xac94kqx-source/nixos/modules/system/boot/kernel.nix':
> 
>        … while evaluating the option `boot.extraModulePackages':
> 
>        … while evaluating definitions from `/nix/store/mg2cbakykwxl3hf76ia02zv5xac94kqx-source/nixos/modules/virtualisation/virtualbox-host.nix':
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: function 'anonymous lambda' called with unexpected argument 'virtualbox'
>        at «github:NixOS/nixpkgs/6ff04cacda7e836e602bb6ecd84ca5487fbc6ffe?narHash=sha256-x1FG2Wwz9pa1nIe3eRsCPzrU9Y5y5Ockg9RUmABdZGk%3D»/pkgs/os-specific/linux/virtualbox/default.nix:1:1:
>             1| {
>              | ^
>             2|   stdenv,
> ```
> 
> We can either revert this change or pass `virtualboxHardened = virtualbox;` in the module

https://github.com/NixOS/nixpkgs/pull/588287#discussion_r4696992354

### Steps to reproduce

`virtualisation.virtualbox.host.enable = true;`
nixpkgs with https://github.com/NixOS/nixpkgs/pull/588287 merged

### Expected behaviour

evaluates fine

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 27.05 (Axolotl), 27.05.20261125.d0ebba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/1avvigqkvc3v8fs6237q20bn3188q69a-source`


### Notify maintainers

@FriedrichAltheide 
@parthy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593243
