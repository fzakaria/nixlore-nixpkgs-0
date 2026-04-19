From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add shadow and shadowtools (local discrete-event network simulator)
Date: Sun, 19 Apr 2026 19:29:15 +0000
Message-ID: <511525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511525
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Shadow](https://github.com/shadow/shadow) is a local, discrete-event network simulator that directly executes real application code. It enables realistic, scalable private network experiments with distributed systems containing thousands of network-connected processes on a Linux laptop, desktop, or server.

Shadow was originally developed to simulate the Tor network locally, but it is also useful for similar tasks, such as a local regtest cluster for Bitcoin. It can inject random network packet loss defined by a deterministic seed. It also supports fast-forwarding through waiting, which lets it simulate wait-heavy scenarios, such as months of real network operation, while using only a small amount of wall-clock time.

The name `shadow` is already taken in nixpkgs, so this package is named `shadow-network-simulator`.

[shadowtools](https://github.com/shadow/shadow/tree/main/shadowtools) is a Python package containing tools for working with the [Shadow](https://shadow.github.io/) simulator. At the moment it contains a single tool, `shadow-exec`, which streamlines running a single command in a single-host Shadow simulation.

## Manual testing

- `shadow --version` and `shadow --help` work
- A minimal one-host simulation running `/bin/echo` completes successfully.
- The upstream [examples/apps/nginx](https://github.com/shadow/shadow/tree/main/examples/apps/nginx) scenario completes successfully, and the client receives the nginx welcome page.

Manual `shadow-exec` smoke tests also passed:

- `shadow-exec --help`
- `shadow-exec -- echo hello-from-shadowtools` -> `hello-from-shadowtools`
- `shadow-exec -- pwd` -> `/root`
- `shadow-exec -- date -u` -> `Sat Jan 1 00:00:00 GMT 2000`
- `shadow-exec -- bash -c 'date -u +%H:%M:%S; sleep 5; date -u +%H:%M:%S'` -> `00:00:00`, then `00:00:05`

## Things done

- Built on platform:
  - [x] x86_64-linux (the only platform supported by Shadow)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/511525
base-commit: b302aa5244ef8c5da6d02249b475c1b84b2c3b97
