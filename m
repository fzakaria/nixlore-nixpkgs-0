From: "ytausch" <ytausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.litellm: 1.98.0 -> 1.100.1, anchor updateScript version regex
Date: Tue, 15 Sep 2026 08:03:56 +0000
Message-ID: <563504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563504
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `updateScript` version regex is unanchored, so it matches the numeric
prefix of litellm's prerelease tags:
```
$ nix-update python3Packages.litellm --version-regex 'v([0-9]+\.[0-9]+\.[0-9]+)'
1.98.0 -> 1.102.0
```
`v1.102.0` does not exist. litellm publishes `v1.102.0-rc.1` and
`v1.102.0-dev.2` alongside stable tags, and `re.match` accepts their
`v1.102.0` prefix. `is_unstable` is then passed the already-extracted
number, which no longer contains `rc`/`dev`, and the `releases.atom` feed
carries no prerelease flag, so the nonexistent version is treated as
stable. Fetching its source fails with a 404:
```
failed to retrieve hash when trying to update litellm.src
curl: (22) The requested URL returned error: 404
cannot download source from any mirror
```
The update script has therefore failed on every run since the regex was
loosened in db6c4dfcb (2026-05-24), and the package has been bumped by
hand since. See the log at https://r.ryantm.com/log/litellm/ — the
2026-09-14 run still fails the same way.

Anchoring the regex keeps prerelease tags out of the candidate set and
resolves to the latest stable release:
```
$ nix-update python3Packages.litellm --version-regex 'v([0-9]+\.[0-9]+\.[0-9]+)$'
1.98.0 -> 1.100.1
```
The version bump to 1.100.1 is included because it is what the fix
unblocks.

This only fixes the update script; there is no user-visible behaviour
change. The underlying nix-update defect (the stability check inspecting
the extracted version rather than the original tag) is a separate
upstream issue and is not addressed here.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

Verification performed locally:

- `nix-build -A python3Packages.litellm` succeeds; both `src` and
  `cargoDeps` hashes were refreshed by `nix-update` and re-checked.
- `nixpkgs-review rev` on `aarch64-darwin` evaluates 77 derivations,
  which is well under the 500-rebuild threshold for targeting `master`.
- `litellm --help` runs. `doCheck = false`, since the upstream tests
  require network access.

Not run: `nixosTests.litellm` requires a Linux builder, which was not
available on the machine this was prepared on.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Assisted-by: OpenAI Codex (DeepSeek 4.1 Flash)

Reviewed manually. I take accountability for this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563504
base-commit: 8148e3a2b8369e3e0863b90d9c5e61ca06792c3b
