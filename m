From: "zlatkoc" <zlatkoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oasdiff: init at 1.33.0
Date: Wed, 07 Oct 2026 09:22:22 +0000
Message-ID: <571231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571231
X-GitHub-Login: zlatkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [oasdiff](https://www.oasdiff.com), a CLI to compare OpenAPI specs and detect breaking changes.

- Version 1.33.0, built from the upstream tag with `buildGoModule`.
- `ldflags` match the upstream `.goreleaser.yml`, so `oasdiff --version` reports the real version; `versionCheckHook` verifies it.
- `subPackages = [ "." ]` builds only the main binary, not the `examples/` programs.
- Adds myself as maintainer in a separate commit.

Tested: `oasdiff breaking old.yaml new.yaml` correctly reports a changed path-parameter type as a breaking change.

AI disclosure: prepared with the help of Claude Code (Claude Opus 5.5), which ran the build, hash, formatting and review steps and drafted this description. I reviewed the changes myself. The package expression itself is my own.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571231
base-commit: 92559d34fc4ee5513c1be6029a8be7b76772ca70
