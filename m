From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] devsy, devsy-desktop: init at 1.16.2
Date: Mon, 06 Jul 2026 23:20:19 +0000
Message-ID: <539095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539095
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `devsy`, the CLI for Devsy, and `devsy-desktop`, the Electron desktop app, using the upstream source release for version 1.16.2. The desktop app depends on the CLI package, bundles it into the app resources, and builds with Node.js 24 and Electron 43.

Automation disclosure: this PR was prepared with assistance from OpenAI Codex (GPT-5). I reviewed the generated changes and verification output before submission.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Verification:

- Evaluated both package versions as `1.16.2` and both `__structuredAttrs` values as `true`.
- Instantiated `devsy` and `devsy-desktop`.
- Built `devsy`; `devsy --version` reports `v1.16.2`, and the unchanged upstream tests pass.
- Built `devsy-desktop` with Node.js 24 and Electron 43; verified its wrapper, application resources, bundled CLI, and bundled CLI version `v1.16.2`.
- Targeted `treefmt` passed with no changes.
- `git diff --check upstream/master...HEAD` passed.
- `nixpkgs-vet` validated successfully against the exact current `upstream/master` commit.
- `nixpkgs-review rev HEAD --no-shell --systems aarch64-darwin -p devsy -p devsy-desktop --print-result` built `devsy` and `devsy-desktop`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539095
base-commit: 0339b5c856d8c73bf2c9d7cd574ca395e1219015
