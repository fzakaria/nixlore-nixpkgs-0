From: "Benricheson101" <Benricheson101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchYarnDeps: fix filename collisions for git deps with different revisions
Date: Thu, 20 Aug 2026 15:42:54 +0000
Message-ID: <554725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554725
X-GitHub-Login: Benricheson101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchYarnDeps` produces a broken yarn artifact when `yarn.lock` contains more than one of the same git dependency with different revisions. This can happen when two `git+...#rev` dependencies coexist anywhere in the dependency tree.

The cache filename for a git dependency is derived from the git repo URL alone, with `#rev` discarded. This means two `nix-prefetch-git` invocations of the same repo will race writing to `RepoName.git.tmp`, ultimately failing the build over an existing git lockfile, or nondeterministically overwriting one version with another.

This PR appends the git revision to the end of the derived file name. Non-git dependencies are unaffected, since their filenames include the package version.

## Reproducible Example

`yarn.lock`
```yaml
"semver-new@git+https://github.com/npm/node-semver.git#6e05b7637396ac66522cff8731f07cfe0ef49a29":
  version "7.8.5"
  resolved "git+https://github.com/npm/node-semver.git#6e05b7637396ac66522cff8731f07cfe0ef49a29"

"semver-old@git+https://github.com/npm/node-semver.git#8640bd68f1653e504b53e9be4030eccdfe4c307a":
  version "7.8.4"
  resolved "git+https://github.com/npm/node-semver.git#8640bd68f1653e504b53e9be4030eccdfe4c307a"
```
`repro.nix`
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.fetchYarnDeps {
  yarnLock = ./yarn.lock;
  hash = "sha256-y4ulvP99lMjmjnjoSSivWW/1iQBsvvLLwT5zwqSrmn8=";
}
```
```sh
$ nix-build repro.nix
...
error: Cannot build '/nix/store/4phsc6xs0q256jpxbq88a3y7zwm8xzlj-offline.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gym4vcajg2kasbnmc68ngip2y4hs9j8v-offline
       Last 23 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > downloading git+https://github.com/npm/node-semver.git
       > downloading git+https://github.com/npm/node-semver.git
       > Error: Command failed: nix-prefetch-git --out node-semver.git.tmp --url https://github.com/npm/node-semver.git --rev 6e05b7637396ac66522cff8731f07cfe0ef49a29 --builder
       > fatal: cannot copy '/nix/store/hiw6ii978dc8s153v60fzy6myzqxymm7-git-2.55.0/share/git-core/templates/info/exclude' to '/nix/store/gym4vcajg2kasbnmc68ngip2y4hs9j8v-offline/node-semver.git.tmp/.git/info/exclude': File exists
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554725
base-commit: a9a20d647dfda8f183ad5486fe8d421b1cd260cd
