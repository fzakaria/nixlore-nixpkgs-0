From: "pseb" <pseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Sat, 25 Jul 2026 07:47:27 +0000
Message-ID: <545524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524
X-GitHub-Login: pseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Mindwtr, a local-first GTD task manager built with Tauri v2.

Upstream: https://github.com/dongdongbh/Mindwtr

Notes for reviewers:

- **Frontend deps**: the project is a bun workspace monorepo. Since there is
  no first-class bun dependency fetcher in nixpkgs yet, this uses the existing
  fixed-output derivation pattern (`bun install` pinned by `outputHash`).
  `--frozen-lockfile` and `--ignore-scripts` keep it as deterministic as
  possible; the hash has been verified stable across rebuilds. Happy to switch
  to `bun.fetchDeps` once it lands.
- **Build time**: the app vendors whisper.cpp (voice capture), so the Rust
  build is fairly long and needs `bindgenHook` + `cmake`.
- `OPENSSL_NO_VENDOR=1` avoids building OpenSSL from source in a transitive
  `openssl-sys`.
- `libayatana-appindicator` is `dlopen`'d at runtime for the tray icon, hence
  the `LD_LIBRARY_PATH` prefix in `preFixup`.
- Tested: builds and launches on x86_64-linux; desktop entry and icons are
  installed from the deb bundle by `cargo-tauri.hook`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545524
base-commit: c479ffc922681a4799d139ddd212b1f92d4b1d19
