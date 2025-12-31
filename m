From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gerrit: Make package definition generic and add other supported releases
Date: Wed, 31 Dec 2025 23:30:15 +0000
Message-ID: <475734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
The Gerrit project usually maintains the last 3 minor releases and there
might be reasons for not using the most recent one, like a breaking
change or a bug. NixOS has only the most recent version packaged at the
moment.

To give people using the NixOS package and module infrastructure some
more flexibility, allow adding multiple Gerrit packages by making the
package definition generic, which takes the hash and the version as
additional arguments, and move the bits specific to version 3.14 to
`3_14.nix`.

Versioned package names follow the scheme `gerrit_y_xx`,
e.g. `gerrit_3_14`, while `gerrit` points to the most recent version
managed by package.nix.

To make sure `passthru.tests` uses the appropriate package, set
`services.gerrit.package` to `finalAttrs.finalPackage` in the generic
package definition.

Use majorMinor version as base string to be matched in the update
script, so that only point releases are considered. Customize the path
to the Nix file containing the version and hash strings which should be
patched. Otherwise it tries to patch generic.nix.

The following command was used to verify new versions are detected and
patched correctly.

    nix-shell maintainers/scripts/update.nix --argstr package gerrit_3_14
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475734
base-commit: 9ce9b6fc6e1aef5130dddc9dd85608daba6e4dd4
