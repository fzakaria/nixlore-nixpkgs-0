From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 11:12:09 +0000
Message-ID: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Sable 2 (sable-next, the rewrite in Rust and Svelte) as new packages, next to the existing Sable 1 `sable-unwrapped`/`sable`. Sable 2 doesn't import Sable 1 sessions, so it's a separate package and users switch when they choose to; `sable-unwrapped` gets a removal notice saying so.

- `sable-next-unwrapped`: the frontend, with the Rust core compiled to WebAssembly with the matching `wasm-bindgen-cli`; source from git.sable.moe, upstream's release channel, so `nix-update` finds the releases
- the C code in the Rust dependencies is compiled for wasm with clang from `llvmPackages` (`CC_wasm32_unknown_unknown`/`AR_wasm32_unknown_unknown`), like upstream's own package; without it 26.12.x fails to link
- `sable-next`: the frontend with its `config.json`, using the same wrapper as `sable`
- license: AGPL-3.0-or-later for the code and CC BY 4.0 for the UI sounds. Upstream relicensed the sounds from CC BY-NC 4.0 after https://git.sable.moe/SableClient/sable-next/issues/1885, so the package is fully free
- noise suppression uses RNNoise from the pnpm deps
- `SABLE_FOSS=1` turns off the sourcemaps, they're only useful with sentry and were about a third of the output (91 MB -> 43 MB)

Tested 26.12.2 on x86_64-linux: everything works. `nixpkgs-review` passes on x86_64-linux.

Based on @bartoostveen's packages from the review in #573087. sable-desktop will build on `sable-next-unwrapped` afterwards.

Parts of this were done with AI assistance (Claude Code), including the testing. I reviewed all of the changes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577286
base-commit: 5e1206dbdd40812411172f3616112aaff48893be
