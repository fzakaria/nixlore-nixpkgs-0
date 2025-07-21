From: "xyzst" <xyzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs/zsh/zsh-syntax-highlighting: not guaranteed to be sourced last in .zshrc
Date: Mon, 21 Jul 2025 03:50:07 +0000
Message-ID: <427051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427051
X-GitHub-Login: xyzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Per `zsh-users/zsh-syntax-highlighting` documentation [1], it is highly recommended for this plugin to be sourced _last_ in the `.zshrc` file. The current implementation defines the `source ...` in the correct place in `.zshrc` file with this basic configuration:

```
# pkgs.nix
programs.zsh.enable = true;
programs.zsh.syntaxHighlighting.enable = true;
```

```
# .zshrc
...
source /nix/store/s174ygq4dfqyl2sfjj5s5qrxgcsd9dyl-zsh-syntax-highlighting-0.8.0/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_HIGHLIGHTERS+=()
```

However, when mixed with other modules that offer zsh shell integration such as `programs.zoxide`, this no longer becomes the case:

```
# pkgs.nix
programs.zsh.enable = true;
programs.zsh.syntaxHighlighting.enable = true;
programs.zoxide.enable = true;
programs.zoxide.enableZshIntegration = true;
```

```
# .zshrc
...
source /nix/store/s174ygq4dfqyl2sfjj5s5qrxgcsd9dyl-zsh-syntax-highlighting-0.8.0/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_HIGHLIGHTERS+=()



eval "$(/nix/store/kj5m3952cjq6a39g6yjpx2v9pf5x1vif-zoxide-0.9.8/bin/zoxide init zsh )"
```

It's not clear if there are any other plugins competing to be the last line(s) in the `.zshrc` file, but at least for zoxide. It doesn't necessarily need to be defined last, only needs to be `eval` after `compinit` [2].

> Add this to the end of your config file (usually ~/.zshrc):
> 
> eval "$(zoxide init zsh)"
> 
> For completions to work, the above line must be added after compinit is called. You may have to rebuild your completions cache by running rm ~/.zcompdump*; compinit.

Workaround exists by using `programs.zsh.initContent` and defining a high order number so it's sourced at end of file:

```
programs.zsh.initContent = 
  let
          zshSyntaxHighlighting = lib.mkOrder 5000 ''
            if [[ -f "${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
              source "${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
            fi
          '';
    in
      lib.mkMerge [
        zshSyntaxHighlighting
      ];
```

[1] https://github.com/zsh-users/zsh-syntax-highlighting?tab=readme-ov-file#why-must-zsh-syntax-highlightingzsh-be-sourced-at-the-end-of-the-zshrc-file

[2] https://github.com/ajeetdsouza/zoxide?tab=readme-ov-file#installation

### Steps to reproduce

* add following to your nix configuration

```
# pkgs.nix
programs.zsh.enable = true;
programs.zsh.syntaxHighlighting.enable = true;
programs.zoxide.enable = true;
programs.zoxide.enableZshIntegration = true;
```

* re-build system (`darwin-rebuild switch --flake ...` , `nh darwin switch`)
* `cat ~/.zshrc`

### Expected behaviour

`source .../share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh` should appear at end of `.zshrc` file, after `eval "$( .../zoxide init zsh)`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I use home-manager w/ nix-darwin

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/nc1dk436v1pam5xxf83j9yaasm7avvb8-source`

### Notify maintainers

@acid-bong @heisfer 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427051
