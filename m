From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: copilot-vim: Why does copilot-vim have an unfree license?
Date: Sat, 30 Aug 2025 10:47:02 +0000
Message-ID: <438578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438578
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The plugin `copilot-vim` has an unfree license in the `nixpkgs` repository when it seems to be completely open source. Even though it is a thin client for the obviously closed source github copilot, the client itself seems to be open source.

### Steps to reproduce

Include copilot-vim in a vim configuration, i.e.:
```nix
plugins = with pkgs.vimPlugins; [ copilot-vim ];
```
and the rebuild will result in an unfree error.

### Expected behaviour

The rebuild shouldn't error out saying the copilot-vim package is unfree.

### Screenshots

_No response_

### Relevant log output

```console
error: Package ‘vimplugin-copilot.vim-2025-04-25’ in /nix/store/l56cz0fnz61vxh4ch0znbgg6nlmhls58-NixOS-25.05/pkgs/applications/editors/vim/plugins/generated.nix:3305 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "copilot.vim"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

### Additional context

It seems this is caused by https://github.com/NixOS/nixpkgs/blob/17acc60494feeeaae3c6c4c372e04e8e4cfa0558/pkgs/by-name/co/copilot-node-server/package.nix#L38.
However, it is worth noting that the `copilot-node-server` here is in fact unmaintained and the maintainer recommends a switch to the official github package https://www.npmjs.com/package/@github/copilot-language-server which seems to also be open source.

### System metadata

N/A

### Notify maintainers

No maintainers, I am happy to take it up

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438578
