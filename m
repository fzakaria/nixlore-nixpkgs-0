From: "StudioLE" <StudioLE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/atuin: fails with `could not create config file` when settings is empty
Date: Mon, 19 Oct 2026 21:03:30 +0000
Message-ID: <576122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576122
X-GitHub-Login: StudioLE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

If atuin is enabled but no atuin settings are set then it fails with an error as the `/etc/atuin` directory does not exist.

The module defines `/etc/atuin` as the config directory:

https://github.com/NixOS/nixpkgs/blob/8ce73368d1efd4d657e9064d29b144a52046b4e8/nixos/modules/programs/atuin.nix#L125

But it only creates the settings file (and directory) if settings are provided:

https://github.com/NixOS/nixpkgs/blob/8ce73368d1efd4d657e9064d29b144a52046b4e8/nixos/modules/programs/atuin.nix#L128-L129

atuin then expects the directory to exist when it tries to write a settings file:

https://github.com/atuinsh/atuin/blob/1b4eb4901d256637c75849f0e4f82e476934b922/crates/atuin-client/src/settings.rs#L1673


### Steps to reproduce

1. Enable the atuin module without any atuin settings

```nix
{
  programs.atuin.enable = true;
}
```
2. Rebuild and login

3. The following error appears at the top of the session:

```
Error: could not load client settings

Caused by:
   0: could not create config file
   1: failed to create file `/etc/atuin/config.toml`: No such file or directory (os error 2)

Location:
    crates/atuin-client/src/settings.rs:1673:54
```


### Expected behaviour

Expected atuin to start with default settings.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This occurred using ZSH but I don't believe that's related to the bug itself. 

All programs:

```nix
  programs.zsh.enable = true;
  programs.atuin.enable = true;
  programs.direnv.enable = true;
  programs.starship.enable = true;
  programs.zoxide.enable = true;
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.20261012.7993f34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5asg9p28d93d13jq7ddpqc25djza5wml-source`
```

### Notify maintainers

@SuperSandro2000 @Sciencentistguy @0x4A6F @r-vdp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576122
