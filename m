From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_carapace_1.3.3_=E2=86=92_1.4.1?=
Date: Wed, 06 Aug 2025 12:26:30 +0000
Message-ID: <431446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431446
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

carapace

### Version in unstable

1.4.1

### Version in stable

1.3.3

### Reasoning for backport

carapace 1.3.3 included a [change to support nushell 0.105.x](https://github.com/carapace-sh/carapace-bin/pull/2796), and was [backported to stable](https://github.com/NixOS/nixpkgs/pull/422509). But that change to carapace was not backwards-compatible with older nushell, and stable has nushell 0.104.0, [breaking carapace with nushell](https://github.com/nix-community/home-manager/issues/7517).

carapace 1.4.1 includes a [change to support nushell 0.106.x as well as make the previous change backwards-compatible](https://github.com/carapace-sh/carapace-bin/pull/2891).

I've confirmed carapace 1.4.1 from unstable works with nushell from stable, while 1.3.3 does not.

Note I only use carapace with nushell: I'm not sure if there are unrelated changes in carapace 1.4.1 that render it unsafe to backport... Unfortunately this nushell release doesn't look very backport-suitable: carapace won't be the only code broken by the backwards-incompatible changes in nushell 0.105.x and 0.106.x

### Notify maintainers

@mimame 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431446
