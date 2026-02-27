From: "VienDinhCom" <VienDinhCom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sphinx-prompt: fails to build on python3.13 (breaks dependent packages like incus)
Date: Fri, 27 Feb 2026 06:01:11 +0000
Message-ID: <494605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494605
X-GitHub-Login: VienDinhCom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Build failure occurs when evaluating a system using Python 3.13. The package `python3.13-sphinx-prompt-1.10.2` fails to build, which cascades into failures for dependent packages such as `python3.13-sphinx-notfound-page` and ultimately prevents system derivations (e.g. `incus`) from building.

This makes full system builds fail when these dependencies are included.

### Steps to reproduce
```sudo nixos-rebuild switch --upgrade```
### Expected behaviour

All Python Sphinx-related packages should build successfully under Python 3.13, allowing dependent packages and full system builds to complete.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/wia71l2ym7w60y9qg5wlrk33xm4si845-python3.13-sphinx-prompt-1.10.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4b5fhjs91qz1jh88gk57sw8sf0xswybq-python3.13-sphinx-prompt-1.10.2
         /nix/store/dpypfbkbzif2ipgf9f4f6vc3mvqs2s2l-python3.13-sphinx-prompt-1.10.2-dist
error: Cannot build '/nix/store/7538yddsys5ai6av6rknngz8c3h27az7-python3.13-sphinx-notfound-page-1.1.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fd0wjp6hwndw9apd2hfl1qif567iirca-python3.13-sphinx-notfound-page-1.1.0
         /nix/store/qcdv1v8g6z2g92x994nmnznwpj0i6dfx-python3.13-sphinx-notfound-page-1.1.0-dist
         /nix/store/vmnwdgrp5kmm8wfgwwavbax9c5qrqfni-python3.13-sphinx-notfound-page-1.1.0-doc
copying path '/nix/store/mxylb81fv1n7skrdlrxnpbzf344mkhy4-curl-8.18.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/pd89mifbqi1hgwn05xkcmb1j4ngsrj88-50-coredump.conf.drv'...
error: Cannot build '/nix/store/hbansnbhr7cfj37yzycdmwsj5hwflk2y-python3-3.13.12-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zvd2ak0lpxgqkmhzwg8vcdv5d48rhdwc-python3-3.13.12-env
error: Cannot build '/nix/store/9lw5l0hnfs8qixvq7j12mjx7a3z8nwk5-incus-lts-6.0.5-unstable-2026-01-23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0dr74abgbrik3ib8sdkaxs1qfwqxib4b-incus-lts-6.0.5-unstable-2026-01-23
         /nix/store/m4vxqy2dikl3c6vyaw5zmd6axzafs55f-incus-lts-6.0.5-unstable-2026-01-23-agent_loader
         /nix/store/s0sdyfr6chdzhxyqv5ansgrbj7shlzcd-incus-lts-6.0.5-unstable-2026-01-23-doc
error: Cannot build '/nix/store/9lw5l0hnfs8qixvq7j12mjx7a3z8nwk5-incus-lts-6.0.5-unstable-2026-01-23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0dr74abgbrik3ib8sdkaxs1qfwqxib4b-incus-lts-6.0.5-unstable-2026-01-23
         /nix/store/m4vxqy2dikl3c6vyaw5zmd6axzafs55f-incus-lts-6.0.5-unstable-2026-01-23-agent_loader
         /nix/store/s0sdyfr6chdzhxyqv5ansgrbj7shlzcd-incus-lts-6.0.5-unstable-2026-01-23-doc
error: Cannot build '/nix/store/zimrg7a5p5f09ixx7k4i2dcrrm1dfzzn-unit-incus-startup.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sgpgcd4sdvarjp1c5jk1dyd86b8fwmxc-unit-incus-startup.service
error: Cannot build '/nix/store/d277gffycphvi6lnnfkq1i3nx2v0h0cg-unit-script-incus-preseed-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mn07lzq68wjibv59i51nrn23i5f0far7-unit-script-incus-preseed-start
building '/nix/store/ipmyl8ylisajlkh0860if07wnbksnrij-udisks2.conf.drv'...
error: Cannot build '/nix/store/ykfjcl0hvbzy1j5hh4l1zam1jhqaxb43-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jba2la5jv7pss9d6prsbpwn3f9kskl8q-system-units
copying path '/nix/store/g21qfm40ppq15mmz6n8l48m5k26i8ngf-fontconfig-2.17.1-bin' from 'https://cache.nixos.org'...
building '/nix/store/c5hdh0nxy0xv10dk6fq5wcdkszzs3rqh-users-groups.json.drv'...
building '/nix/store/gn18qyjv2yy5bx5xflfx9qkr8pdgi1ax-vim-pack-dir.drv'...
error: Cannot build '/nix/store/sfvc3c7071sl0qxdbglx979hw05rwwhy-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/03xvv97h4qplx2gp8zawslixgamc7as9-etc
error: Cannot build '/nix/store/8jasy0qb00yycn2k9515gm8dh266kd94-nixos-system-master-26.05pre953160.2fc6539b481e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rnpwwpjllm9fzc6mf0858syqpz1jngk0-nixos-system-master-26.05pre953160.2fc6539b481e
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

* Failure appears specific to Python 3.13
* Likely incompatibility in `sphinx-prompt` with newer Python version
* Causes cascading failures across unrelated packages due to documentation dependencies

### System metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05pre942779.d6c719321308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/74lrn4968lcj1hhf53lp08wai0dbjamx-nixos/nixos`
```
### Notify maintainers

@KAction

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494605
