From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shadowsocks-rust: add enovamaker as maintainer
Date: Wed, 21 Oct 2026 17:38:37 +0000
Message-ID: <576931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576931
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopting the orphaned `shadowsocks-rust` package (`maintainers = [ ]` on master). One-line change in `meta.maintainers`; no version or build change. I'm already a nixpkgs maintainer (mscp, #570478; nyx, #575746) and a member of nixpkgs-maintainers.

Tested on x86_64-linux (Nix on Ubuntu/WSL): `nix-build -A shadowsocks-rust` builds, `ssserver --version` prints `shadowsocks 1.25.0`, the `sslocal`, `ssmanager`, `ssserver`, `ssservice` and `ssurl` binaries are installed. `nix-build --check` reports that a local rebuild "may not be deterministic: output differs" from the one in the cache; `meta.maintainers` does not change the derivation, so this is independent of this PR. With diffoscope the only difference is the build timestamp embedded in four of the five binaries (`BUILD_TIME` from `build-time` 0.1.3, which does not read `SOURCE_DATE_EPOCH`; the crate's unreleased `main` branch does); after masking that timestamp the four binaries are identical. I did not run nixpkgs-review (the change is `meta` only) or the NixOS module `services.shadowsocks`; this PR does not touch the module.

Disclosure: this description was drafted with LLM assistance (Claude, via Claude Code). I ran the build, `--check`, `ssserver --version` and diffoscope locally. The timestamp-masking comparison and the reading of the `build-time` source and history were run by Claude Code on my machine; I reviewed the logs and the crate source, and I'm accountable for the claims in it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576931
base-commit: d14351124581c7392395d98d04a5253df8b6e52d
