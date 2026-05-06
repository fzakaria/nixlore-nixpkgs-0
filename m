From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minimal-bootstrap: fix early-musl-userland flake on parallel builds
Date: Wed, 06 May 2026 16:16:25 +0000
Message-ID: <517360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517360
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At `--max-jobs >= 2`, four `early-musl-userland` derivations flake intermittently (~10% rate on x86_64-linux): `gnused` (4.2), `gnumake-musl`, `gnutar-musl`, and the heirloom `gnutar` (1.12).

Two failure modes, same post-unpack root cause:

- `gnutar` / `gnutar-musl`: extracted with mescc-tools `untar`, which drops exec bit on `build-aux/missing`
- `gnused-4.2` / `gnumake-musl`: extracted with `tar xzf`, which preserves perms but occasionally leaves `Makefile.am` newer than `Makefile.in`

Fix: after unpack, `touch` the generated autotools files so regen never triggers, and `chmod +x` the helpers. `touch`/`chmod` come from heirloom `coreutils`, already built earlier via `tinycc-mes`, so adding it as a nativeBuildInput introduces no cycle.

Built all four with `nix-build -A minimal-bootstrap.<pkg>` on x86_64-linux (sandbox, `--max-jobs 2`); all build first try.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test].
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517360
base-commit: 56cf6f88fcd295bd2bb8338c234e3b8672b5e2d3
