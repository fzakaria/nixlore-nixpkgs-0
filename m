From: "anttiharju" <anttiharju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] action-validator: 0.8.0 -> 0.9.0
Date: Thu, 09 Apr 2026 20:08:19 +0000
Message-ID: <508416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508416
X-GitHub-Login: anttiharju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

action-validator received a new update in https://github.com/mpalmer/action-validator/releases/tag/v0.9.0. Full changes in https://github.com/mpalmer/action-validator/compare/v0.8.0...v0.9.0.

nix-packaging wise the meaningful change is that action-validator now shells out to `git ls-files`. Therefore I have wrapped it with `gitMinimal`.

~~Since some of the tests now assume they are 1) run in a git repository 2) have access to git cli, it seems like `doCheck = false;` is the right approach. I seem to recall that for reproducibility reasons Nix does not provide a `.git` in the build/test environment. Happy to be corrected.~~

Tried using `leaveDotGit`, but the tests would keep failing the same way. Searched other `package.nix` about it and found a `git init` pattern combined with `preCheck`/`postCheck`. With this tests pass consistently so I believe it's satisfactory.

This PR also adds a postPatch so that `action-validator -V` correctly reports its version. This is similar how the source repository dynamically updates the version in its CI pipelines before compiling.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs. (this is difficult to do exhaustively, I have read them in the past exhaustively, have skimmed them now, and I believe this should fit the expected pattern -- first real PR in this repo)

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508416
base-commit: 2ba6b19e1af037300b021d14a3107323d13e5690
