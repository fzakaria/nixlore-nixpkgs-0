From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] telepresence2: 2.27.3 -> 2.31.2
Date: Mon, 27 Jul 2026 12:18:52 +0000
Message-ID: <546282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546282
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates telepresence2 from 2.27.3 to 2.31.0.

Upstream changes: https://github.com/telepresenceio/telepresence/compare/v2.27.3...v2.31.0

This bump crosses two upstream build-system changes (both introduced in 2.28.0), so the
derivation needed more than a version/hash update:

- **`GOEXPERIMENT=jsonv2`**: upstream migrated to the experimental `encoding/json/v2` /
  `encoding/json/jsontext` stdlib packages, which are still gated behind the experiment
  flag in Go 1.26. Without it the build fails with "build constraints exclude all Go
  files". Mirrors upstream's [`main.mk`](https://github.com/telepresenceio/telepresence/blob/v2.31.0/build-aux/main.mk#L33).
- **fuseftp is now linked into the client binary**: the previous mechanism of embedding a
  separately-built `go-fuseftp` binary (`fuseftp.bits`) no longer exists. The fuseftp FUSE
  filesystem is a regular vendored Go dependency now, which pulls in `cgofuse` and
  requires CGO plus libfuse headers on Linux (upstream builds with `CGO_ENABLED=1` on
  Linux/Darwin since 2.28.0). Accordingly:
  - removed the `go-fuseftp` sub-derivation, the `fuseftp.bits` copy, and
    `CGO_ENABLED=0`; added `fuse` to `buildInputs`
  - removed the now-obsolete `fuseftp-version-matches` passthru test
  - `cgofuse` loads `libfuse.so.2` at runtime via `dlopen` with a bare soname, which
    doesn't resolve on NixOS; patched the vendored `host_cgo.go` to use the store path
    (same approach rclone uses for the same vendored file)

Note for NixOS users: remote volume mounts (`telepresence intercept --mount`) are mounted
with `allow_other`, so they require `programs.fuse.userAllowOther = true;` on the host.
This is not new to this release, but with fuseftp now linked in it also applies to the
default binary without any external sshfs.

Tested end-to-end against a real cluster (k8s v1.31): `connect`, `intercept` with remote volume mounts over both transports (built-in fuseftp with `intercept.useFtp: true`, and sshfs/SFTP), mounted files verified readable.

This PR was openned to advertise the change that was mentioned [here](https://github.com/NixOS/nixpkgs/pull/509204#pullrequestreview-4102050184)

Per the automation/AI policy: the derivation changes were developed with AI assistance
(Claude Code); all changes were reviewed by me and tested end-to-end on a real cluster.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546282
base-commit: c45f39c6c8bfc2ebcdd959738859d52bdd87f86f
