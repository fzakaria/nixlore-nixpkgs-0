From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Mon, 29 Jun 2026 15:13:00 +0000
Message-ID: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated `pulumi` and `pulumiPackages.{pulumi-go node-js pulumi-python}`, which directly depend on the main `pulumi` version.
- Removed `postInstall` lines copying language policy analyzers as these are installed at runtime like resources since [v3.227.0](https://github.com/pulumi/pulumi/releases/tag/v3.227.0)
- Removed skipped tests after verifying related PR's are closed:
  - https://github.com/pulumi/pulumi/pull/19200
  - https://github.com/pulumi/pulumi/pull/20116
- Added myself to `maintainers-list.nix` and to `meta.maintainers` of the packages I updated.
- Added (new) missing dependencies to `python-modules.pulumi`
  - Also disabled some failing tests there.
- Cherry-picked commits from https://github.com/NixOS/nixpkgs/pull/516851 adding `pulumiPackages.pulumi-bun` and adding @niklasravnsborg as maintainer, with consent of the original author.

No LLM-generated code or documentation is included in this change.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
    - Ran `nix build -f . "pulumi.tests^*" --arg config "{ sandbox = true; }"` locally.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Ran `pulumi version` and `pulumi help`, both run normally.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536699
base-commit: 42f1ee567128867bfca9acfb6f10013f9a4ecbec
