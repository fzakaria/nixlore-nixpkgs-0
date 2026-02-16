From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] typescript-go: sync buildGoModule in updateScript, 0-unstable-2026-02-11 -> 0-unstable-2026-04-08
Date: Mon, 16 Feb 2026 04:34:00 +0000
Message-ID: <490934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490934
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Diff: https://github.com/microsoft/typescript-go/compare/08cb84c68ae83b9def5e0132e05362e5061342ab...4b301b2d3a6c626d0c932b6db182c63d9a98505e
* Required go version has been updated in: https://github.com/microsoft/typescript-go/commit/cbceeeca5b7e348f43369309f9f03a2e99669d0e

`buildGoModule` takes some time to use the latest Go version on the master branch. Upstream Go updates quickly, so `nixpkgs-update` PRs are a couple of weeks late with the following error:
```
go: go.mod requires go >= 1.26 (running go 1.25.5; GOTOOLCHAIN=local)
```
This PR adds an updater for `buildGo${MajorMinor}Module`. I think we don't need `buildGoLatestModule` because the upstream updates the Go version only in major updates.

* https://github.com/NixOS/nixpkgs/blob/948ef70f04c4bea6cb3e66d9b93170267bb6fffc/pkgs/build-support/go/README.md?plain=1#L21-L24
* https://github.com/NixOS/nixpkgs/pull/437484
* https://github.com/NixOS/nixpkgs/pull/490142
* https://nixpkgs-update-logs.nix-community.org/typescript-go/2026-02-19.log: `go: go.mod requires go >= 1.26 (running go 1.25.5; GOTOOLCHAIN=local)`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/490934
base-commit: 0f7663154ff2fec150f9dbf5f81ec2785dc1e0db
