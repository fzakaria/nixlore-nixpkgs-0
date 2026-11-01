From: "artogahr" <artogahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] apify-cli: init at 1.12.0; mcpc: init at 0.8.0
Date: Sun, 01 Nov 2026 13:40:19 +0000
Message-ID: <581763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581763
X-GitHub-Login: artogahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two command-line tools from Apify, built from source with their upstream pnpm lockfiles:

- `apify-cli` (https://docs.apify.com/cli) creates, runs and deploys Actors on the Apify platform. The wrapper sets `APIFY_CLI_SKIP_UPDATE_CHECK=1` because the CLI's update notice tells users to update with npm. The install checks run `apify --version` and `apify init`.
- `mcpc` (https://github.com/apify/mcpc) is a command-line client for MCP servers. The built `dist/` is identical to the npm release.

Both install checks load the native keyring module, because both tools silently store credentials in a plain file when that module fails to load. This PR's commit built and passed these checks on x86_64-linux, aarch64-linux and aarch64-darwin in this CI run: https://github.com/apify/nix/actions/runs/41322080850

I work at Apify and will maintain both packages.

I wrote this PR with Claude Code (Claude Opus 5.5). I reviewed the packages and the commits, and built and tested them as listed below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581763
base-commit: 244a318e93b7f24b1336de548c0f5406b7993664
