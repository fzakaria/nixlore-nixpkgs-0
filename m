From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 23 Jan 2026 15:16:38 +0000
Message-ID: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have spent way too much time to build Zotero from source. The only other Linux distribution doing that is Alpine Linux ([build files](https://gitlab.alpinelinux.org/alpine/aports/-/tree/master/community/zotero)).

Todo:
- ~~Fix the git hashes. We unfortunately need fetchSubmodules and leaveDotGit, which leads to these inconsistencies. (Failures with different hashes [here](https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/21292132902) and [here](https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/21292588380))~~
- ~~Have someone actually test the GUI on macos~~
- ~~Shall we limit the platforms to Linux and Darwin?~~
- Is the `doCheck` as input reasonable here? We have to alter the build phase to include tests if we want to run checks...
- There are still some expected, but harmless error messages during build. I could patch them away.
- Actually, the zotero source repos have some binaries that are copied somewhere during the build. This concerns the updater, which I remove, and the launcher for macos, which might be a problem.
- Cleanup commit history (or just squash merge)
- Add release note(?)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/483099
base-commit: 8bf3d93e95ff34696dc320ec0ad8d7dfef0311ae
