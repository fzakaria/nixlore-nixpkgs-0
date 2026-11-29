From: "cy2558" <cy2558@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hadolint (haskellPackages.language-docker, haskellPackages.spdx)
Date: Sun, 29 Nov 2026 03:01:40 +0000
Message-ID: <594855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594855
X-GitHub-Login: cy2558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. `nix build github:NixOS/nixpkgs/332be32d7d0c4a8958a51915e145e99171b16107#hadolint` (current `nixpkgs-unstable`)
2. The build fails because two dependencies fail to configure: `haskellPackages.language-docker` and `haskellPackages.spdx`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/354511813 (language-docker, x86_64-linux), https://hydra.nixos.org/build/354518651 (spdx, x86_64-linux)

### Relevant log output
```console
language-docker-16.0.0:
> Configuring language-docker-16.0.0...
> Error: [Cabal-8010]
> Encountered missing or private dependencies:
>     time >=1.12.2 && <1.14

spdx-1.1.0.1:
> Configuring spdx-1.1.0.1...
> Error: [Cabal-8010]
> Encountered missing or private dependencies:
>     Cabal-syntax >=3.10.3.0 && <3.11 || >=3.12.1.0 && <3.13 || >=3.16.1.0 && <3.17
```
### Additional context

Both are upper-bound failures against the GHC boot packages: `ghc-9.12.4.20261102` ships `time-1.14` and `Cabal-syntax-3.14.2.0`, which are outside the bounds above.

The failure appears to start with the package set update in #521260 (GHC 9.10.3 -> 9.12). `hadolint` last built on Hydra on 2026-11-11 (2.14.0). It now fails on x86_64-linux, aarch64-linux and aarch64-darwin:

- https://hydra.nixos.org/build/354498752 (x86_64-linux)
- https://hydra.nixos.org/build/354498781 (aarch64-linux)
- https://hydra.nixos.org/build/354498765 (aarch64-darwin)

Because `hadolint` and the two libraries have no `meta.maintainers`, I'm notifying the Haskell team.

Disclosure: an LLM-based coding agent helped investigate this failure and draft this report. I reviewed it before submitting.

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 23.6.0, macOS 14.7.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.35.6`
- nixpkgs: flake input pinned to `332be32d7d0c4a8958a51915e145e99171b16107`

### Notify maintainers

@cdepillabout @maralorn @sternenseemann @wolfgangwalther

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594855
