From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.licenses: Change SPDX exception handling
Date: Fri, 02 Oct 2026 13:34:36 +0000
Message-ID: <569454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569454
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## First commit
Fixes what seems like an issue with `mkLicense` to me. It uses `optionalAttrs` but the attributes are always present due to having default values. I can split this into its own PR if necessary.

## Second commit
Addresses the [issue pointed out by @jtojnar here](https://github.com/NixOS/nixpkgs/pull/567953#pullrequestreview-5342429716). Repeating the commit message:

The semantics of SPDX exceptions, added using the "WITH" operator, are that they can change clauses from the license or add new ones. An exception could change the entire license, it overrides it.

`handleComplexProperty` recursed for licenses with exceptions, combining the result with `&&`. This means the exception can only override boolean properties to be more false. This is clearly not the intended semantics.

Ideally exceptions would only define the properties that they want to override but the intended way to create them seems to be `mkLicense`, which sets all the properties to default values. This makes it impossible to detect whether an exception means to override a certain property or is just set to the default. (An override could be equal to the default if the license is different from the default so we cannot detect equality with default values to determine intent to override.)

The only way to respect exceptions as overriding the license they apply to is to only check the exception.

> [!note]
> The main drawback is that exceptions need to be created copying properties that you don't want to override from the license you want to apply them to.

> [!note]
> This approach is as small of a change as possible. A better solution would involve changing how all the helpers work, not relying on errors so we can check the exception first and then if it doesn't define the property, check the license.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569454
base-commit: 92d8d0b17d9a38f062e4b27a86fa1f8efffdf425
