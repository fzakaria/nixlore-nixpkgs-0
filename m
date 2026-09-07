From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pulumi: 3.255.0 -> 3.263.0
Date: Mon, 07 Sep 2026 14:25:14 +0000
Message-ID: <560902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560902
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `pulumi` 3.255.0 → 3.262.0, as well as all derivations which reuse its `src` and `version` (`pulumiPackages.pulumi-{bun,go,nodejs,python}`, `python3Packages.pulumi`).

Changelog: https://github.com/pulumi/pulumi/blob/v3.261.0/CHANGELOG.md (covers v3.256.0 through v3.261.0)

Changes beyond the hash bumps:

- Nine new tests in `pkg/cmd/pulumi/project/newcmd` are skipped; they all fail in the sandbox with `no language plugin 'pulumi-language-yaml' found`, so they join the existing "Requires pulumi-yaml" group.
- `pulumi` now expresses the Pulumi team via `meta.teams` instead of inlining its members into `meta.maintainers`, and adds me (@wrbbz) as an individual maintainer.
  I already maintain `pulumi-bin`.
- My current commit-signing key is added to my `maintainer-list.nix` entry.

Note for reviewers: `python3Packages.pulumi`'s `test_component_registers_outputs` failed once during a heavily parallel `nix-build -A pulumi.tests` run and passed on retry (and passed in the protobuf5 variant on the first run).
It looks load-sensitive rather than a regression, so I did not deselect it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions
and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review
usage].
- [ ] Tested basic functionality of all binary files,
usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or
breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md],
[maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560902
base-commit: 18f2faeb9725c275c8d38f4d121102cb5063744d
