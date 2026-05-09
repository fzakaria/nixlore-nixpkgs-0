From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] herdr: init at 0.7.0
Date: Sat, 09 May 2026 08:04:53 +0000
Message-ID: <518310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# herdr: init at 0.7.0

Adds `herdr` at 0.7.0, an agent multiplexer that lives in your terminal.

Release: https://github.com/ogulcancelik/herdr/releases/tag/v0.7.0

The package builds the Rust CLI, uses Zig 0.15 for the vendored `libghostty-vt` dependency, and registers `kevinpita` as the package maintainer.

Checks are disabled because upstream binary tests spawn live `herdr` processes and assert host process details. Those tests are renamed, added, or changed between releases, so keeping Nix-only patches for them has been brittle.

AI assistance was used to help prepare this update. I reviewed the resulting changes.

Validation:
- `nix-build -A herdr`
- `nix-build lib/tests/maintainers.nix`
- `./result/bin/herdr --version` -> `herdr 0.7.0`
- `nixpkgs-review rev HEAD -b f60bf3d1ece330f80b3933c69912d376b8898f9d -p herdr --run "herdr --version" --print-result`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/518310
base-commit: f60bf3d1ece330f80b3933c69912d376b8898f9d
