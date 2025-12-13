From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: translateLocally: binary does not access language packages
Date: Sat, 13 Dec 2025 16:39:18 +0000
Message-ID: <470482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470482
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Besides the binary package `translateLocally` several language packs are available, e.g.: `translatelocally-models.fr-en-tiny`. The packages install without problem:

```nix
  environment.systemPackages = with pkgs; [
    translatelocally # Translate locally
    translatelocally-models.en-de-base
    translatelocally-models.de-en-base
    translatelocally-models.et-en-tiny
    translatelocally-models.en-et-tiny
    translatelocally-models.fr-en-tiny
    translatelocally-models.en-fr-tiny
  ];
```

Unfortunately, when you launch the application `translateLocally` it does does not find the languages.

### Steps to reproduce

 When you launch the application `translateLocally` it does does not find the languages.

### Expected behaviour

It finds the installed languages.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround `configuration.nix`:

```nix
{ config, pkgs,  ... }:

let
  # Collect all modells in one dir in store.
  translatelocallyModels = pkgs.symlinkJoin {
    name = "translatelocally-models";
    paths = with pkgs.translatelocally-models; [
      en-de-base
      de-en-base
      et-en-tiny
      en-et-tiny
      fr-en-tiny
      en-fr-tiny
    ];
  };
in
{
  environment.systemPackages = with pkgs; [
    translatelocally # Translate locally
    translatelocally-models.en-de-base
    translatelocally-models.de-en-base
    translatelocally-models.et-en-tiny
    translatelocally-models.en-et-tiny
    translatelocally-models.fr-en-tiny
    translatelocally-models.en-fr-tiny
  ];

  # Append the models directory to `XDG_DATA_DIRS`.
  environment.sessionVariables = {
    XDG_DATA_DIRS = [
      "${translatelocallyModels}/share"
    ];
  };
}
```

It seems one must reinstall the boot loader. I do it with:

     sudo nixos-rebuild --install-bootloader --flake .



### System metadata

```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.20251209.09eb77e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/wdqrnd6fkxdsf4xn2kkfa8f42shfw0i3-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/470482
