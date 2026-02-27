From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Fri, 27 Feb 2026 03:44:45 +0000
Message-ID: <494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add `hat-trie` (`0.7.1`), a dependency used by Kvrocks. Homepage: https://github.com/Tessil/hat-trie
- Add `kvrocks` (`2.15.0`), a Redis-protocol-compatible key-value database backed by RocksDB. Homepage: https://kvrocks.apache.org/
- Add `kvrocksTestHook`, a reusable test hook for packages/tests requiring a local Kvrocks instance.
- Add `prometheus-kvrocks-exporter` (`1.0.8`) for Prometheus metrics collection from Kvrocks. Homepage: https://github.com/RocksLabs/kvrocks_exporter
- Add NixOS module `services.kvrocks` for declarative Kvrocks service management.
- Add NixOS module `services.prometheus.exporters.kvrocks` for declarative exporter deployment.
- Add/extend NixOS tests (`nixos/tests/kvrocks.nix`, `nixos/tests/prometheus-exporters.nix`) to cover service startup and exporter metrics endpoint.
- Add NixOS 26.05 release notes entries for both new modules.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/494568
base-commit: 3828c54594e4be8de64e26df7b9c9dae073ef38f
