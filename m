From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation/Feature: Preferred install option for packages
Date: Fri, 10 Jul 2026 20:56:15 +0000
Message-ID: <540501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540501
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Some packages, when used on NixOS, are meant to be used in specific `module.packages` options. By default, because it has no way to know otherwise, https://search.nixos.org tells all packages to be installed in `environment.systemPackages`.

For instance, my package [`kbd-ergol`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/kb/kbd-ergol/package.nix) only has the expected behaviour if it is installed in `console.packages`.

On the `nixpkgs` side, I think this would be rather trivial to implement, most of the work being documentation, but also one check that may run as a PR check rather than a nix test.

The corresponding issue in `nixos-search` is https://github.com/NixOS/nixos-search/issues/1380 .

### Proposed solution

Provide a `meta.preferredInstallOption` attribute that should a string (or something else) representing a valid `listOf package` option, and document that attribute somewhere.

This attribute should be allowed to be null or unset, then representing the default `environment.systemPackages` value.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/540501
