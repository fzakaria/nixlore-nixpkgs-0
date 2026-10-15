From: "running-grass" <running-grass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bun: 1.4.2 -> 1.4.4
Date: Thu, 15 Oct 2026 07:49:21 +0000
Message-ID: <574334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574334
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update bun to 1.4.4 (superseding the earlier 1.4.3 in this branch).

Changelogs:
- https://bun.sh/blog/bun-v1.4.3
- https://bun.sh/blog/bun-v1.4.4

The version bump comes with updated `fetchurl` hashes for the three supported
platforms (`aarch64-darwin`, `aarch64-linux`, `x86_64-linux`). The download URLs
are unchanged apart from the version. Upstream `master` is still on `1.4.2`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. See the disclosure below.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - `nix-build -A bun` succeeds; `./result/bin/bun --version` and `./result/bin/bunx --version` both print `1.4.4`, and `bun -e '...'` evaluates correctly.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Downstream `bun install` FODs

No downstream package is changed in this PR. Note that Bun 1.4.4 changes
`bun install` behaviour — it now skips Linux native optional dependencies built
for the other libc, and resolves peer dependencies more like pnpm — so packages
that install their `node_modules` with `bun install` inside a fixed-output
derivation may need their hashes refreshed. A full `nixpkgs-review` run was not
completed here.

## Automation/AI disclosure

The commit message in this PR includes an `Assisted-by:` trailer; this section
provides the disclosure for the PR summary itself, as required by the
[automation/AI policy].

The version bump and hash updates were prepared with the assistance of an
LLM-based AI tool (**OpenCode**, primary model **DeepSeek V4.1 Flash**). A
responsible human reviewed the change and verified it before submission:
the three upstream release archives were downloaded and their hashes
independently recomputed, and the package was built and executed locally on
`x86_64-linux` as described above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574334
base-commit: 42cd13af76c2a1506818356acb7f4954ca8fec9c
