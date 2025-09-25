From: "Postboote1" <Postboote1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: npm-deps
Date: Thu, 25 Sep 2025 19:43:37 +0000
Message-ID: <446132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446132
X-GitHub-Login: Postboote1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

After I added omarchy-nix to my flake and tried to build it I got the following hash Mismatch error:
```
error: hash mismatch in fixed-output derivation '/nix/store/nwrkd2b3yfjsp419v0l93bzlzah1h1na-npm-deps.drv':
         specified: sha256-7kScWi1ySUBTDsGQqgpt2wYmujP9Mlwq3x2FKOlGwgo=
            got:    sha256-zoTe/n7PmC7h3bEYFX8OtLKr6T8WA7ijNhAekIhsgLc=
```
After looking it to the repo I found out that the file npm-deps actually has this "faulty" hash specified

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
evaluation warning: `greetd.tuigreet` was renamed to `tuigreet`
evaluation warning: `programs.zsh.initExtra` is deprecated, use `programs.zsh.initContent` instead.

                    Example: programs.zsh.initContent = "your content here";
evaluation warning: matt profile: The option `programs.vscode.extensions' defined in `/nix/store/m4mjbqrlh3jvpfrk6j9w7ng426n8a702-source/programs/vscode/vscode.nix' has been renamed to `programs.vscode.profiles.default.extensions'.
evaluation warning: matt profile: The option `programs.kitty.theme' defined in `/nix/store/m4mjbqrlh3jvpfrk6j9w7ng426n8a702-source/programs/kitty/kitty.nix' has been changed to `programs.kitty.themeFile' that has a different type. Please read `programs.kitty.themeFile' documentation and update your configuration accordingly.
evaluation warning: The option `services.samba.shares' defined in `/nix/store/m4mjbqrlh3jvpfrk6j9w7ng426n8a702-source/system/services.nix' has been renamed to `services.samba.settings'.
evaluation warning: 'immersed-vr' has been renamed to 'immersed'
error: hash mismatch in fixed-output derivation '/nix/store/nwrkd2b3yfjsp419v0l93bzlzah1h1na-npm-deps.drv':
         specified: sha256-7kScWi1ySUBTDsGQqgpt2wYmujP9Mlwq3x2FKOlGwgo=
            got:    sha256-zoTe/n7PmC7h3bEYFX8OtLKr6T8WA7ijNhAekIhsgLc=
error: 1 dependencies of derivation '/nix/store/1pwdakmxqjk0ny0rqggxiz1jfdhdlxcn-vicinae.drv' failed to build
error: 1 dependencies of derivation '/nix/store/961gxdya4cd6vy4f90mlz26lwwq0ish9-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/73li8mbp6kkyjv1w3prsan2zs8m9nqag-vicinae.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wcbmqp04gnglxizr2hyi8b3vxx6ym578-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vzqxpmnnqczhiamvgn4r9ka82nkjhpj6-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kl94dczldkdpdgacqip7a22y540m6k86-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1j9p9vlwplmyyyr079wm14d8fdssd7jf-nixos-system-nixosmatt-25.11.20250806.c2ae88e.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixosmatt".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250806.c2ae88e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source`

### Notify maintainers


@corngood 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446132
