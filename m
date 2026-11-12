From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] starsector: 0.98a-RC8 -> 0.98.5a-RC7
Date: Thu, 12 Nov 2026 19:52:41 +0000
Message-ID: <587337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587337
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `starsector` from `0.98a-RC8` to `0.98.5a-RC7` and adds me (`twstagg`) to
`meta.maintainers`.

RC7 supersedes RC4. Compared with RC4, the archive adds or removes no files; 12
existing data and JAR files changed. `starsector.sh` is byte-identical, and the
bundled JRE remains version 17. The existing `postPatch` substitutions and
`openjdk17` dependency still apply.

Homepage: <https://fractalsoftworks.com>
Release notes: <https://fractalsoftworks.com/2026/11/11/starsector-0-98-5a-release/>

## Testing

    $ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A starsector

The build succeeds on `x86_64-linux` with the unfree allowance this package
requires, and the game was launched from the built package on `x86_64-linux`.

- The PR's `Lint / nixpkgs-vet` and `Lint / treefmt` checks pass.
- The installed package contains `starsector.sh`, `native/linux`,
  `compiler_directives.txt`, `data` and `graphics`; `jre_linux` and
  `starfarer.api.zip` are removed.

## Notes for reviewers

The package's `passthru.updateScript` scrapes
`https://fractalsoftworks.com/preorder/` for the version. The site returns HTTP 403
to `curl`, so the script gets no version and exits before `update-source-version`.
I bumped the version manually; the update script is unchanged.

## AI disclosure

Per the automation/AI policy: this PR text and the commits were drafted with LLM
assistance (pi agent "Bob", model Qwen3.8-Flash-Yamz). All changes were manually
reviewed by me, built, and tested before submission; commits carry `Assisted-by:`
trailers.

## `nixpkgs-review` result

Run with `nixpkgs-review pr 587337 --no-shell --print-result`, commit `0b93cffc20e1`.

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- starsector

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587337
base-commit: f9e03ef8562c6b2aa7dd4961fcd71997874cfbe1
