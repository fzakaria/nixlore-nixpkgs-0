From: "shortwavesurfer2009" <shortwavesurfer2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cuprate: init at 0.1.0-unstable-2026-10-08
Date: Tue, 27 Oct 2026 05:24:29 +0000
Message-ID: <579537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579537
X-GitHub-Login: shortwavesurfer2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Cuprate](https://cuprate.org), a Monero node implementation written in
Rust, as `pkgs.cuprate`, providing the `cuprated` executable.

The package pins upstream commit
[`857af95c043d588e750908f6c6c64d2b13556720`](https://github.com/Cuprate/cuprate/commit/857af95c043d588e750908f6c6c64d2b13556720),
dated 2026-10-08, with version `0.1.0-unstable-2026-10-08`. This post-0.1.0
development snapshot includes blockchain pruning, which reduces disk usage
when enabled and is unavailable in the latest release.

Packaging includes:
- Commit metadata supplied through `GITHUB_SHA`, since the source archive
  excludes Git metadata.
- An RPATH entry for the C++ runtime required by RandomX.
- The `cuprated` library unit tests and an installed-executable help check.
- Initial platform support limited to `x86_64-linux`.
- My entry in the maintainer list.

Validation performed:
- Successfully built with `nix-build -A cuprate` on x86_64-linux.
- All 13 selected library unit tests passed.
- The installed-executable check passed.
- Manually verified `./result/bin/cuprated -h`, including the presence
  of `--prune`.

Full blockchain synchronization and pruning behavior were not tested as
part of this packaging work.

**AI assistance disclosure:** An OpenAI API assistant using
`openai/gpt-sol-latest` assisted with the package definition, commit
messages, packaging instructions, and this PR description. Both commits
include an `Assisted-by:` trailer. I performed the builds and tests
described above.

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
[cuprate-nixpkgs-build.log](https://github.com/user-attachments/files/33999213/cuprate-nixpkgs-build.log)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579537
base-commit: 3abfe8dfcc8de92751907045fae370b469970002
