From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _1password-connect: init at 1.8.4
Date: Sun, 01 Nov 2026 04:54:24 +0000
Message-ID: <581651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581651
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds the [1Password Connect](https://www.1password.dev/connect) package containing the api and sync binaries
> The 1Password Connect server provides a REST API that can be used to securely access data from your 1Password account.

upstream only [distributes](https://www.1password.dev/connect/get-started#step-2-deploy-1password-connect-server) this via docker/kubernetes images: [1password/connect-api](https://hub.docker.com/r/1password/connect-api) & [1password/connect-sync](https://hub.docker.com/r/1password/connect-sync)
both images are released in parallel, and the version numbers kept in sync with the version of the "connect" service as a whole: [changelog](https://github.com/1Password/connect/blob/main/CHANGELOG.md)
the images appear to be thin wrappers around 2 dynamically linked go executables

exes are pulled/extracted from the two docker images for this
licence is unfree since there is no license for it (same as other 1password packages)
there is a github repo (https://github.com/1Password/connect) but its just a README and other markdown files, no source

update script included to bump the hashes in the json file, and 2 basic version testers are used to ensure the binaries actually function

a lot of this is lightly based off the [`youtrack`](https://github.com/NixOS/nixpkgs/blob/3342b958bf1be1ba723b78980e13be5c1b4b36f0/pkgs/by-name/yo/youtrack/package.nix) package

i will follow this up with a nixos module to actually run the services
decided to keep the PRs separate to reduce friction

Assisted-by: OpenCode (GLM 5.3 Flash)
Code cleaned up and reviewed/tested by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581651
base-commit: f521b8f259acf3082a1b6100065c5b2032583d81
