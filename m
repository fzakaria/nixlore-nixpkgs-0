From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lib.systems, nixos/ldso, nix-ld, ld-audit-search-mod: use the expanded dynamic linker path
Date: Sat, 05 Dec 2026 16:54:20 +0000
Message-ID: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #593146 and #593419.

On musl (`.../lib/ld-musl-*`) and glibc for arm, power64, riscv, and loongarch64, `bintools.dynamicLinker` is actually a shell glob. Anything using it at eval time just gets the literal pattern, and while unquoted interpolation in build scripts usually works by accident (via bash globbing), it still breaks in assignments like `export VAR=...`.

Since the bintools wrapper already expands the glob and writes the real path to `${bintools}/nix-support/dynamic-linker`, we can just read it from there at build time instead of maintaining a manual platform-to-loader mapping like in #593146:

- **`nixos/ldso`**: generate the `tmpfiles.d` entry in a derivation instead of `systemd.tmpfiles.rules` so the stub gets the real loader name. Updated `nixos/tests/stub-ld` to read the same file.
- **`nix-ld`**: read `${bintools}/nix-support/dynamic-linker` for both `NIX_LD` in `preCheck` (fixing the unexpanded glob assignment) and `ldpath`.
- **`ld-audit-search-mod`**: pass `NIX_RTLD_NAME` via `cmakeFlagsArray` in `preConfigure` instead of computing it with `baseNameOf` at eval time.

Thanks to @Gskartwii for the suggestion!

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598019
base-commit: 7c02752cb442925904523dbc5fa3a56095fde093
