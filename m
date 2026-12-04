From: "albertbogusz" <albertbogusz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tix: Install runtime files for stub generation
Date: Fri, 04 Dec 2026 13:46:14 +0000
Message-ID: <597507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597507
X-GitHub-Login: albertbogusz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tix` runtime stub generation via `[stubs.generate]` in `tix.toml` [looks for `generate-stubs-runtime.nix`](https://github.com/JRMurr/tix/blob/ccb804fa81e457e3ab4b528a6c7a7cded6addd42/crates/lsp/src/store_stubs.rs#L348-L350) (plus [`extract-options.nix` and `lib.tix`](https://github.com/JRMurr/tix/blob/ccb804fa81e457e3ab4b528a6c7a7cded6addd42/nix/generate-stubs-runtime.nix#L17-L18)) in `$out/share/tix`, next to the binary.

Upstream installs these files in its [own build](https://github.com/JRMurr/tix/blob/ccb804fa81e457e3ab4b528a6c7a7cded6addd42/nix/rust.nix#L50-L57), but the package here doesn't. As a result, `tix check` prints this warning (and the LSP logs a similar one):

    Warning: stub generation failed, using defaults: generate-stubs-runtime.nix not found at /nix/store/...-tix-.../share/tix/generate-stubs-runtime.nix

...and falls back to the minimal built-in stubs, so `@nixos`/`@home-manager` contexts aren't typed against the real options.

This adds a `postInstall` that installs the same three files upstream does.

Note: on `aarch64-darwin`, stub generation now gets past the missing-files error but then fails with `not an ELF executable` in [`generate-stubs-runtime.nix`](https://github.com/JRMurr/tix/blob/ccb804fa81e457e3ab4b528a6c7a7cded6addd42/nix/generate-stubs-runtime.nix#L250-L262), which runs `patchelf` on the binary. This is an upstream limitation unrelated to this change, and until it's fixed, Darwin builds will still fall back to the built-in stubs as before, but now after a failed `nix build` instead of failing immediately. I have not tested on Linux, but I expect this to allow full stub generation.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597507
base-commit: 6c459bb596195601eab56ee7b083471a059ac9f3
