From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] quarto: 1.9.37 -> 1.10.18, add aarch64-linux and aarch64-darwin support
Date: Wed, 05 Aug 2026 18:28:16 +0000
Message-ID: <549623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549623
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves: #268427, #544275, and #393246
Partially addresses: #256074
Related: #521260, #461018, #547564

Updates quarto to 1.10.18 and makes the package work on the platforms aarch64-linux and aarch64-darwin.
plus a set of runtime and metadata defects found while verifying it.

Changelog: https://github.com/quarto-dev/quarto-cli/releases/tag/v1.10.18
Compare: https://github.com/quarto-dev/quarto-cli/compare/v1.9.37...v1.10.18

Four commits:

1. `quarto: 1.9.37 -> 1.10.18`. Hashes taken from the release's own
   `quarto-1.10.18-checksums.txt` and converted with `nix hash to-sri`.
2. `quarto: support aarch64-linux and aarch64-darwin`.
3. `quarto: provide bin/tools with nixpkgs tools and upstream typst-gather`. `bin/tools/$ARCH_DIR` is now rebuilt with symlinks to the nixpkgs deno,
   pandoc, typst, esbuild and dart-sass, the two binaries without a substitute are kept and patchelfed, and `bin/tools/pandoc` is restored for the pre-1.4 layout.
4. `quarto: fix meta.license, install man page, add version check and update script`.
   Correct license. The man page moves to
   `share/man/man1/quarto.1` so `man quarto` resolves. `passthru.tests.quarto-check` used the
   top-level `quarto` attribute, so `quartoMinimal` tested full `quarto` instead of itself.

### Known pre-existing limitation, not introduced here

`passthru.tests.quarto-check` fails, and so does `quarto render`, with:
```
Aeson exception:
Error in $: Unknown option "syntax-highlighting"
```
quarto >= 1.10.18 pins pandoc >= 3.10 and emits pandoc >= 3.8 flags, while nixpkgs `pandoc` is 3.7.0.2.

not a regression from this PR. The root cause is the outdated `pandoc` in nixpkgs, tracked by #519484 and #521713.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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

### Validation run
```
nix-build -A quarto                                          # versionCheckPhase passes
nix-build -A quartoMinimal
nix-build --argstr system aarch64-linux -A quartoMinimal      # via binfmt
nix-instantiate --eval --strict -A quarto.meta.platforms
nix-instantiate --eval --strict --argstr system <s> -A quarto.src.url   # each platform
./result/bin/quarto --version                                 # 1.10.18
./result/bin/quarto call typst-gather --help                  # exits 0, errored before
ls -l result/bin/tools/*/                                     # symlinks resolve, typst-gather
                                                              # and deno_dom present
test -e result/bin/tools/pandoc
man -l result/share/man/man1/quarto.1.gz
update-source-version quarto 1.10.18 --ignore-same-version --source-key=sources.<platform>
nixfmt --check pkgs/by-name/qu/quarto/package.nix
nix-instantiate -A rstudio -A rPackages.quarto -A vimPlugins.quarto-nvim
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549623
base-commit: d4b85439240e10751026671baba5f1750fa119b3
