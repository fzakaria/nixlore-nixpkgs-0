From: "Geekiac" <Geekiac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-interactive: init at 0.1.0
Date: Sun, 27 Sep 2026 14:27:14 +0000
Message-ID: <567518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567518
X-GitHub-Login: Geekiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [nix-interactive](https://github.com/Geekiac/nix-interactive) (`nixi`), an interactive historical diff viewer for Nix generations: browse NixOS and home-manager generations in a TUI, see package-level diffs between any two (output matches `nvd diff`), why a package is present (`nix why-depends`), and which commits of your configuration repo produced each generation.

`nvd` and `git` are put on the wrapper's PATH with `--suffix` for its nvd and commit views; `nix` is left to the user's PATH so it matches their daemon.

**Smoke test** (on a NixOS machine with at least two system generations):

```sh
nix-build -A nix-interactive
./result/bin/nixi diff -1      # previous vs current system generation, same output as nvd diff
./result/bin/nixi list         # generations with dates
./result/bin/nixi              # the TUI; press ? for keys, q to quit
```

**Testing done:** built on x86_64-linux with sandboxing; the build runs the upstream test suite (41 tests) and a `versionCheckHook` install check. Ran the binaries against real system and home-manager generations and compared `nixi diff` with `nvd diff` on several generation pairs (identical). Evaluated on aarch64-linux and aarch64-darwin. `passthru.updateScript` uses `nix-update-script`.

**AI disclosure:** the package expression, the maintainer entry, the commit messages and this description were drafted with Claude Code (Claude Opus 5.5); the commits carry `Assisted-by:` trailers. The upstream tool was also developed with it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (evaluates; not built)
  - [ ] aarch64-darwin (evaluates; not built)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (It can't run on my shallow clone; I built the package, which runs its 41-test suite in the sandbox, and evaluated it on each platform.)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567518
base-commit: 15c78dc95ebcb93357f608c449d0b595388260dc
