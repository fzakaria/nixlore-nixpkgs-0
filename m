From: "matty-kuhn" <matty-kuhn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nanoemoji: incorrect hash
Date: Fri, 14 Aug 2026 21:24:29 +0000
Message-ID: <552793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552793
X-GitHub-Login: matty-kuhn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

the hash specified in this file: https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/development/python-modules/nanoemoji/default.nix for `fetchFromGithub` is incorrect. in the file, it specifies `sha256-gM53wlQSV/X7rDND6P7/fKpX0M28RDnWkGGOHQ+SK+g=`, but the actual value is `sha256-FysyKC01XBnRiur5RR9fcsTxQqE8x0JJHSoe3q6JtKc=`. full error:

```
error: hash mismatch in fixed-output derivation '/nix/store/828wsg964a5r2pqwjixd76wx7vxfxvlx-source.drv':
         specified: sha256-gM53wlQSV/X7rDND6P7/fKpX0M28RDnWkGGOHQ+SK+g=
            got:    sha256-FysyKC01XBnRiur5RR9fcsTxQqE8x0JJHSoe3q6JtKc=
```

### Steps to reproduce

have nanoemoji somewhere in your dependency tree, and try to run a build (i don't have it explicitly listed so not sure what is bringing it in)

### Expected behaviour

build succeeds

### Screenshots

_No response_

### Relevant log output

```console
evaluating derivation 'git+file:///home/user/.nix#nixosConfigurations."host".config.system.build.toplevel'
error: hash mismatch in fixed-output derivation '/nix/store/828wsg964a5r2pqwjixd76wx7vxfxvlx-source.drv':
         specified: sha256-gM53wlQSV/X7rDND6P7/fKpX0M28RDnWkGGOHQ+SK+g=
            got:    sha256-FysyKC01XBnRiur5RR9fcsTxQqE8x0JJHSoe3q6JtKc=
error: Cannot build '/nix/store/adxsqlvvnzj2admyv54ai9drrcanvsqf-python3.13-nanoemoji-0.16.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2x4f1i3cini8a077pjkczfnfjad42p1x-python3.13-nanoemoji-0.16.0-dist
         /nix/store/xnjzv67il291xs22aii65irqwh3cm9g9-python3.13-nanoemoji-0.16.0
error: Cannot build '/nix/store/k82cgzf9bmdcy8lvk95x2dqzav4m9fz7-python3.13-gftools-0.9.998.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/67gb4zp3ca6nfra311sdll3f8xk0lkiy-python3.13-gftools-0.9.998
         /nix/store/pzy75ngnlk85k9vygqyxz6wz7yn4dbmy-python3.13-gftools-0.9.998-dist
error: Cannot build '/nix/store/f5imm0b81j98lv0b28qwl434lpibs2x4-jetbrains-mono-2.304.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g9m19mypcq42gaf47xvhbki9v02yp9m5-jetbrains-mono-2.304
error: Cannot build '/nix/store/a3c4lhsbnrkhyhyslial4yid4k0ynbhk-fc-00-nixos-cache.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/swgha7myz3x5ygq4cnvlvqnnl3sf1vki-fc-00-nixos-cache.conf
error: Cannot build '/nix/store/6qd7f7japgzc99la4i3f9q2lc0qlzv7p-fontconfig-conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5jx9vs4cll1w1jyr4za3sl0k0i785fy6-fontconfig-conf
error: Cannot build '/nix/store/jy21vaps1pxi38f2s6y8bamf1lq84ybs-fontconfig-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f80mkpic5rpf6ay2jq4vs2yf4ahsm0qv-fontconfig-etc
error: Cannot build '/nix/store/jhx57wwjgz6b8rcr4d7ciipdwi8yy928-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mmbjnz7j9jpjdpdzijafnm38s9fwi8wz-etc
error: Cannot build '/nix/store/6j1z3nimpx8iqpzx768cis1zx1zvvsaq-nixos-system-host-26.11.20260813.0e251e2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bipi5jkixkprmb2iqwp6k862g6sxdrmf-nixos-system-host-26.11.20260813.0e251e2
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/user/.nix#nixosConfigurations."host".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260801.148bab9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/j3wl46dgzlyr8bhqh0k24any86x0wn1j-source`

### Notify maintainers

@999eagle 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552793
