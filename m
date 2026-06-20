From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.sidekick-nvim: copilot-language-server is an optional dependency, should not be in runtimeDeps
Date: Sat, 20 Jun 2026 16:07:53 +0000
Message-ID: <533648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533648
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`copilot-language-server` is listed in the `runtimeDeps` of `vimPlugins.sidekick-nvim`. The docs are a bit confusing on this point (see folke/sidekick.nvim#331), but the plugin is actually functional without it. Only the Next Edit Suggestion (NES) feature requires it, but [NES can be disabled](https://github.com/folke/sidekick.nvim#can-i-use-this-without-nes-just-for-cli-tools) and the docs do state [Copilot is only required for NES](https://github.com/folke/sidekick.nvim#do-i-need-a-github-copilot-subscription).

This is particularly annoying as `copilot-language-server` has an unfree license, meaning someone intending to only use functionality which doesn't require copilot nonetheless has to potentially modify their config to accommodate the unfree license.

### Steps to reproduce

1. Install or build the derivation `vimPlugins.sidekick-nvim`.

### Expected behaviour

`copilot-language-server` not installed, as it is not required for all uses.

### Screenshots

_No response_

### Relevant log output

```console
$ nix build nixpkgs#vimPlugins.sidekick-nvim
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'vimplugin-sidekick.nvim-2.3.0-unstable-2026-04-22'
         whose name attribute is located at /nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source/pkgs/stdenv/generic/make-derivation.nix:647:11

       … while evaluating attribute 'runtimeDeps' of derivation 'vimplugin-sidekick.nvim-2.3.0-unstable-2026-04-22'
         at /nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source/pkgs/applications/editors/vim/plugins/overrides.nix:4196:5:
         4195|   sidekick-nvim = super.sidekick-nvim.overrideAttrs {
         4196|     runtimeDeps = [
             |     ^
         4197|       copilot-language-server

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'copilot-language-server-1.495.0' in /nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source/pkgs/by-name/co/copilot-language-server/package.nix:47 because it has an unfree license (‘GitHub Copilot License’)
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
             "copilot-language-server"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533648
