From: "ttimasdf" <ttimasdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: espanso: `espanso edit` cannot open the editor
Date: Wed, 29 Oct 2025 02:10:03 +0000
Message-ID: <456646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456646
X-GitHub-Login: ttimasdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running `espanso edit` results in an error preventing the editor from opening, which I suspect is a PATH-related issue.

```bash
$ espanso edit
Editing file: /home/user/.config/espanso/match/base.yml
Error: could not start editor at: vim
```

Additionally, none of the following attempts work, even though both vim and vscode are installed on my system.

```bash
#export EDITOR=vim
#export EDITOR=code
#export EDITOR=$(which code)
```

### Steps to reproduce

snippets from my configuration.nix

```nix
  services.espanso.enable = true;
  services.espanso.package = pkgs.espanso-wayland;
  # ...
    # workaround: [ERROR] Error: could not open uinput device
    boot.kernelModules = [ "uinput" ];

    # workaround permission denied error on /dev/uinput
    services.udev.extraRules = ''
      KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput", GROUP="input", MODE="0660"
    '';
```

then, run `espanso edit` 

### Expected behaviour

`espanso edit` should open the default editor

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251012.cf3f5c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/la80d03vcf555bkcjp84cij5c4i63m5n-source`


### Notify maintainers

@kimat @n8henrie 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456646
