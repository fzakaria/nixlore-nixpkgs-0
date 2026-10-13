From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] web-apps/stash: improve configuration generation
Date: Tue, 13 Oct 2026 12:31:30 +0000
Message-ID: <573579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573579
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does the following improvements over the existing stash module:

- Refactored `settingsFile` generation to use `stash-config.yaml` and conditionally include plugin/scraper paths.
- Updated file linking logic to correctly handle plugin directories and output paths.
- Added conditional logic to inject sensitive configuration (password, JWT secret, session key) into config files if provided.
- Improved systemd unit file and `ExecStartPre` script for better directory setup and configuration management.
- Updated configuration option descriptions for clarity and better documentation.
- Previously, users trying to use this module (including me) had no idea of half the options it required us to define with no documentation of how or what exactly to do, this change fixes all of that and the user can get started with as little configuration as:
```
stash = {
  enable = true;
  mutablePlugins = true;
  mutableScrapers = true;

  settings = {
    stash = [
       { path = "/media/StashVideos"; }
    ];
  };
};
```
PS: We also need to upgrade the `stash` package to it's latest version

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573579
base-commit: 16db197c2883d29ce856b04c07e9e844d30d9d4f
