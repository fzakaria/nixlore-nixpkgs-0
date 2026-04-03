From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Fri, 03 Apr 2026 04:18:48 +0000
Message-ID: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node config JSON previously only contained `pathTranslators`, leaving all other fields absent. On startup tdarr rewrites its config file with built-in defaults, which resets `pathTranslators` to an empty array and sets `serverIP`/`serverPort` to `0.0.0.0`/`8266`. This caused two bugs:

- `pathTranslators` set via NixOS options had no effect after first start
- Nodes connecting to a remote server would always attempt `http://0.0.0.0:8266` for internal API calls (e.g. /api/v2/update-node) regardless of the configured `serverURL`

Add explicit `serverIP` and `serverPort` options to the node submodule. Although deprecated upstream in favour of `serverURL`, the node binary still reads these fields for internal API calls. Without them the node cannot reach a remote server.

Add a script and one time systemd service to apply the node's configured config to Tdarr's db. This is required due to Tdarr overwriting the json config file at runtime, replacing all values with values declared in the environment, and setting all other values to their default. Using the API these settings can be forced.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506201
base-commit: 625429fb6fef354bffef4d4ad7718876f057aac8
