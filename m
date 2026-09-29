From: "LeviVanDerMaas" <LeviVanDerMaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: Clarify or improve interaction between `nix.settings.nix-path` and `nixpkgs.flake.setNixPath`
Date: Tue, 29 Sep 2026 23:32:02 +0000
Message-ID: <568431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568431
X-GitHub-Login: LeviVanDerMaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Currently, `nixpkgs.flake.setNixPath` works by using `lib.mkDefault` to set (not prepend) the value of `nix.settings.nix-path`.  This means that if the user sets a value regularly for `nix.settings.nix-path`, then the effect of  `nixpkgs.flake.setNixPath`  is silently overridden. Similarly, there is no indication in the description of `nix.settings.nix-paths` that if it does not explicitly get set, then it's default would be silently overridden if `nixpkgs.flake.setNixPath`.

Aside from being an unintuitive interaction between these two values, especially the former case is also somewhat problematic. The idea behind `nixpkgs.flake.setNixPath` being true by default for NixOS configurations built with flakes is that `<nixpkgs>` lookups receive the actual nixpkgs version the system was built with. However, when this is overriden (or the setting is false), invocations of packages such as with 'nix-shell -p hello` cause packages to be rebuild/refetched even when they were already installed as part of building the system from a flake-provided configuration.

### Proposed solution

I would suggest to either:

1. Explicitly document this interaction, e.g. for `nix.settings.nix-path` add "If this option is not explicitly set and `nixpkgs.flake.setNixPath = true`, its default is set by `nixpkgs.flake.setNixPath` instead." and for `nixpkgs.flake.setNixPath` add "This option has no effect if `nix.settings.nix-path` has been explicitly set."
2. Change `nixpkgs.settings.nix-path` to append/prepend its values to those set by `nixpkgs.flake.setNixPath` if and only if it was explicitly set (and document this accordingly).

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568431
