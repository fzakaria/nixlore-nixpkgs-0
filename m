From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tests.fetchtorrent.{http,magnet}-link-rqbit
Date: Fri, 08 Aug 2025 12:45:10 +0000
Message-ID: <432001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432001
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`NIX_ALLOW_UNFREE=1 nix build --impure --keep-going github:NixOS/nixpkgs/a683adc19ff5228af548c6539dbc3440509bfed3#tests.fetchtorrent.{http,magnet}-link-rqbit`

a683adc19ff5228af548c6539dbc3440509bfed3 is, at time of testing, the tip of nixpkgs-unstable.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/7rkjzaxn4zc45ndf7hwfmr0q5ag2zqfy-source-salted-7i3qw2lvy816.drv':
         specified: sha256-OCsC22WuanqoN6lPv5wDT5ZxPcEHDpZ1EgXGvz1SDYo=
            got:    sha256-P0/lkDuQbg7h9idmnQUVhVGZFSMOHSSWVCd4WGvwrCs=
error: hash mismatch in fixed-output derivation '/nix/store/2giwxvs28chvi54261zkafvnhrxpsfzn-source-salted-m47jjhcrw5x4.drv':
         specified: sha256-OCsC22WuanqoN6lPv5wDT5ZxPcEHDpZ1EgXGvz1SDYo=
            got:    sha256-P0/lkDuQbg7h9idmnQUVhVGZFSMOHSSWVCd4WGvwrCs=
error: build of '/nix/store/2giwxvs28chvi54261zkafvnhrxpsfzn-source-salted-m47jjhcrw5x4.drv^out', '/nix/store/7rkjzaxn4zc45ndf7hwfmr0q5ag2zqfy-source-salted-7i3qw2lvy816.drv^out' failed
```

### Additional context

This failure was introduced by #334884 / `6967dc4ce956 (rqbit: 5.6.1 -> 6.0.0, 2024-08-15)`. The problem is that, as of that commit, rqbit behaviour changes to put the downloaded content in a subdirectory of the `out` directory.

The upstream behaviour change was introduced in ikatson/rqbit#164 / `0e71b80d (Try to address issue 161, 2024-08-03)` to resolve ikatson/rqbit#161.

I believe this isn't built by Hydra because the test relies on a non-free torrent, per https://github.com/NixOS/nixpkgs/blob/9c229ca56ad9465d39546aee219f1fa5868ce26f/pkgs/build-support/fetchtorrent/tests.nix#L10.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

### Notify maintainers

Maintainers for rqbit: @cafkafk @ToasterUwU 

No obvious maintainers for fetchtorrent, but paging some contributors who might be interested: @MatthewCroughan @roberth @pbsds 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432001
