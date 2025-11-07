From: "tom-wegener" <tom-wegener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.zsh: things set in interactiveShellInit get overwritten
Date: Fri, 07 Nov 2025 14:37:44 +0000
Message-ID: <459476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459476
X-GitHub-Login: tom-wegener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Configuration set in `zsh.interactiveShellInit` gets overwritten with later settings.


mcfly does not get used for searching my history but when I use 

it works as expected.

Shouldn't the extra config in `interactiveShellInit` come last since the config could be overwritten by something that comes later? 


### Steps to reproduce

```nix
zsh = {
    enable = true;
    interactiveShellInit = ''
        eval "$(${lib.getExe pkgs.mcfly} init zsh)"
        eval "$(${lib.getExe pkgs.mcfly-fzf} init zsh)"
     '';
};
``` 
and try to use mcfly via Shift+R

### Expected behaviour

As user I would expect that settings from `interactiveShellInit` overwrite everything else or at least do not get overwritten.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```nix
zsh = {
    enable = true;
    promptInit = ''
        eval "$(${lib.getExe pkgs.mcfly} init zsh)"
        eval "$(${lib.getExe pkgs.mcfly-fzf} init zsh)"
     '';
};
``` 

works.

### System metadata

fetching path input 'path:/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tomw/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tomw/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/tomw/.nix-profile/etc/xdg/nix/nix.conf:/home/tomw/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/tomw/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tomw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jsm35mkk7kp6yd268rfwhp4f1bs0h397-lix-2.93.3/share`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@pSub @Artturin 

I'm not sure if you are both the right ones, if not I'm sorry.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459476
