From: "BastianAsmussen" <BastianAsmussen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchFromForgejo: implement as first-class fetcher
Date: Fri, 24 Apr 2026 12:53:25 +0000
Message-ID: <513072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513072
X-GitHub-Login: BastianAsmussen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchFromForgejo` was previously an alias for `fetchFromGitea`, which delegates to `fetchFromGitHub` with `githubBase = domain`.
Public repos work fine (same archive URL shape).
Private ones break: the inherited path hits `/api/v3/` (GitHub Enterprise prefix), whereas Forgejo's API lives at `/api/v1/`.
Auth env vars were also GitHub-namespaced.

Replaces the alias with a proper first-class fetcher modeled after `fetchFromGitLab`, with correct Forgejo API paths, netrc token auth, and `NIX_FORGEJO_PRIVATE_TOKEN`.
`fetchFromCodeberg` updated to delegate to it directly.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513072
base-commit: 731c113fa5f6db1b7b831b9ba79253b094c4832d
