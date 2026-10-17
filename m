From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsndfile: add patches for CVE-2024-50612, CVE-2026-37555
Date: Sat, 17 Oct 2026 19:10:30 +0000
Message-ID: <575364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575364
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Target branch: `staging` (5001+ rebuilds, as earlier `libsndfile` PRs).

This change adds the upstream fixes for CVE-2024-50612 and CVE-2026-37555 to `libsndfile` 1.2.2 with `fetchpatch`. No release contains them.

- CVE-2024-50612: https://github.com/libsndfile/libsndfile/commit/4755f5bd7854611d92ad0f1295587b439f9950ba (PR libsndfile/libsndfile#1045)
- CVE-2026-37555: https://github.com/libsndfile/libsndfile/commit/cdadf9a65fdc1f28da9d235eb443d5f5e57010d2 (PR libsndfile/libsndfile#1123)
- https://github.com/libsndfile/libsndfile/commit/9a829113c88a51e57c1e46473e90609e4b7df151 (part of the CVE-2022-33065 fixes, PR libsndfile/libsndfile#979). It fixes the same type of integer overflow in the IMA ADPCM codec, in the AIFF path. The 1.2.2 release does not contain it.

Verification: staging is not in the binary cache, thus I built `libsndfile` on a `master` base (5f02ea8e996e) with this commit applied. The package file is the same on `staging` and on that base.

I built only on x86_64-linux, from a `master` base. I did not run `nixpkgs-review` or the NixOS tests.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Claude (an LLM) found the upstream fix commits and wrote the change and this description. The submitter examined and approved the change before this PR was opened.

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_017suXJrdCohj4k1zNZaRkEg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575364
base-commit: 77543b70184aae72c49dbdef0e7f4e718cd65060
