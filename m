From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/libinput: does not install `libinput` package to environment.systemPackages
Date: Thu, 22 Jan 2026 13:31:42 +0000
Message-ID: <482677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482677
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The libinput module does not add the `libinput` package to the system `environment.systemPackages`. 
I would expect the option `services.libinput.enable` option to install the `libinput` package but this doesn't seem to be the case. I can't seem to track down if there is a reason for this or not. 

Not sure if I'm correct in thinking that the package should be installed so feel free to correct me if this isn't the norm for `services` modules.

My current use case was running `libinput list-devices` to create some configs in my compositor and getting the command not found error, despite having `services.libinput.enable = true;` in my config. 

### Steps to reproduce

1. Add `services.libinput.enable = true;` to system config & rebuild. 
2. Run any `libinput` command from a terminal to observe the "command not found" error.

The package added isn't in the [module source](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/hardware/libinput.nix).

### Expected behaviour

`libinput` package should be installed when `services.libinput.enable = true`

### Screenshots

_No response_

### Relevant log output

```console
❯ libinput             
zsh: command not found: libinput
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.5-zen1, NixOS, 26.05 (Yarara), 26.05.20260119.bde0902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(ben): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/x9d5a0qh9bgpgqaw01imj9fvwq67rv4q-nixpkgs/nixpkgs`

### Notify maintainers

@codyopel @jtojnar 
---
Only maintainers I could find related to libinput, apologies if you don't also maintain the nixos module. 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482677
