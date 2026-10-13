From: "gburd" <gburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pcompress: init at 4.5.0
Date: Tue, 13 Oct 2026 01:31:55 +0000
Message-ID: <573443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573443
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [pcompress](https://codeberg.org/gregburd/pcompress), a parallel compressor and archiver with deduplication, delta compression and encryption. It splits its input into chunks and compresses them in parallel with zstd, LZMA, PPMd, libbsc, LZ4, zlib, bzip2, or an adaptive per-chunk choice. It can also deduplicate, delta-encode and encrypt (AES / XSalsa20) each chunk.

`src` is the 4.4.0 release tarball rather than `fetchFromGitHub`. pcompress builds its bundled, pinned lz4, zstd, libbsc and libarchive in-tree, and it applies its own patch to libarchive. Those come from git submodules, which GitHub's generated archives leave out, so the release tarball is the only archive that contains them. `./config` is a hand-written script rather than autoconf. `strictDeps` and `__structuredAttrs` are both enabled. `KMP_AFFINITY=disabled` in `preCheck` avoids an LLVM libomp topology assertion that fires inside the aarch64 build sandbox. The check phase runs the upstream unit and integration suites (`make check`).

I'm the upstream maintainer, and this PR also adds me to `maintainer-list.nix` in its own commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin (upstream CI builds and tests macOS arm64 and x86_64; not built through nixpkgs on Darwin)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. No passthru.tests; `checkPhase` runs the upstream unit and integration suites, and `versionCheckHook` runs at install check.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. Not run to completion: its full evaluation ran out of memory on my machine. The package is new and has no reverse dependencies.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Disclosure under the automation/AI policy: this package expression and the PR text were written with the help of an LLM coding agent (pi; claude-opus-5-5, and claude-fable-5-2 for the 4.3.x and 4.4.0 updates). Both commits carry an `Assisted-by:` trailer. I reviewed the expression, built and tested it (with `strictDeps` and `__structuredAttrs`) on x86_64-linux and aarch64-linux, and checked it with `nixfmt` and `nixpkgs-hammering`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573443
base-commit: 90933264d9d88bc6280b48671c49e230c3b488f8
