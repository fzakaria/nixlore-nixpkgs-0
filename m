From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Wed, 05 Aug 2026 09:16:21 +0000
Message-ID: <549465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes : #545243
See: https://github.com/mautrix/meta/releases/tag/v0.2607.0
Since the latest release, the package for Instagram is split from the other Meta services.
This causes that currently with the mautrix-meta-instagram setup, the connection fails on nixos :
```
State update for xxxx xxxx: TRANSIENT_DISCONNECT (meta-transient-disconnect) not resolved after waiting 3 minutes: Disconnected from server, trying to reconnect
```
For this PR, I tried to follow the path that involved no migration on the end user.
- I chose not to split the package in two because it is still based on the same source, and probably that code is shared between the two packages:
  - This is the downside of requiring the usage of `getExe'` because now we have multiple binaries, and mautrix-meta is still the default
- I chose to keep the same module for Mautrix Meta and Mautrix Instagram, as I would love to one day merge all the Mautrix modules (see #338249). This also has the benefit of requiring no change in the end NixOS configuration
  - The downside is added complexity in the module (even if it is pretty simple)

This PR is currently in production on my NixOS server: https://github.com/hatch01/flake/blob/main/apps/matrix/instagram.nix

During my tests on this PR, I noticed that the two mautrix-meta tests (mautrix-meta-sqlite, mautrix-meta-postgres) were broken even before my modifications. So I fixed them on the side: recent upstream Mautrix updates changed the configuration schema (moving the database block out of appservice), altered the bots' welcome messages, and added YAML comments that broke our regex-based token extraction.
Broken since: #342988

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549465
base-commit: 633e5a9178934fc9d5af3e088d087ee1ef593050
