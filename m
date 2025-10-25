From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xwaylandvideobridge: Removed from plasma6?
Date: Sat, 25 Oct 2025 12:35:56 +0000
Message-ID: <455529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455529
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I use desktopmanager.plasma6 and normally removed the xwaylandvideobridge as there is no need for it

But now I get this issue:

```
… while evaluating definitions from `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source/nixos/modules/services/desktop-managers/plasma6.nix':

       … while evaluating the option `environment.plasma6.excludePackages':

       … while evaluating definitions from `/nix/store/0vgp3bbbzpc1dsbmk32y7kwkm8drwjr6-source/configuration/modules/kde-plasma.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'xwaylandvideobridge' missing
       at /nix/store/0vgp3bbbzpc1dsbmk32y7kwkm8drwjr6-source/configuration/modules/kde-plasma.nix:35:9:
           35|         kdePackages.xwaylandvideobridge 
             |         ^
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."PC".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
/etc/nixos ❯❯❯                                                                 
```

Was it removed from that group or why is this issue happening?

The package also doesnt appear on unstable anymore

### Steps to reproduce

install desktopmanager.plasma6, remove xwaylandvideobridge using

```nix
environment.plasma6.excludePackages = with pkgs; [
   kdePackages.xwaylandvideobridge
];
```

### Expected behaviour

should be removed?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@stepbrobd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455529
