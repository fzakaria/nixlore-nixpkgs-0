From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mattermost: remove buildPlugin npm-lockfile-fix hook that never ran
Date: Fri, 04 Dec 2026 14:33:40 +0000
Message-ID: <597520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597520
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mattermost.buildPlugin` passes a `postFetch` hook that runs `npm-lockfile-fix` to `fetchNpmDeps`, but `fetchNpmDeps` has never run `postFetch`.

So this PR removes the hook. Instead, the NixOS manual now suggests running `npm-lockfile-fix` in the `postFetch` of the plugin's `src` fetcher. `fetchNpmDeps` and the main derivation both read `src`, so they see the same fixed lockfile. Other packages in nixpkgs, such as `mattermost` and `garm`, already do this.

Fixing the lockfile in `buildPlugin` would need more than a working hook:
- `npmConfigHook` requires the lockfile in the main derivation to match the one in `npmDeps`. The builder would have to copy the fixed lockfile from `npmDeps` into the main derivation's build directory.
- `npm-lockfile-fix` rewrites the whole file even when nothing is missing (drops the trailing newline). The step would have to be opt-in, or `npmDepsHash` changes for every existing plugin.
- Some lockfiles need plugin-specific edits before the tool can fill them. `mattermost-plugin-jira` has an entry with version `v1.5.0`, for which the tool's registry lookup returns 404[^1].

[^1]: https://github.com/jeslie0/npm-lockfile-fix/pull/9

### Testing

- The two plugins in `nixosTests.mattermost` keep the same output paths.
- `mattermost-plugin-jira` at https://github.com/mattermost/mattermost-plugin-jira/commit/36160662a7a795a3f7c0acec2a366dfe9ee1c022 builds through `buildPlugin` with the lockfile fixed in `src`. Its default `make` target fails on a missing `mattermost-govet`, so I overrode `buildPhase` to run `make dist`.
- `npm-lockfile-fix` fills all 507 incomplete lockfile entries for the manual's https://github.com/mattermost/mattermost-plugin-playbooks/commit/b06e204b804fef1d740be2e314cb94516fad1752 example, and `fetchNpmDeps` on the fixed `webapp` reports no packages without `resolved` URLs.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597520
base-commit: ddf0725473cdf78f7613a2edee16e95c4585e872
