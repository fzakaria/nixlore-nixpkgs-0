From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] go-migrate: adopt and modernize
Date: Tue, 10 Nov 2026 02:55:43 +0000
Message-ID: <585881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585881
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Following up on #584660, I am adopting `go-migrate` and modernizing the derivation.

This enables all upstream remote source drivers (`aws_s3`, `bitbucket`, `github` which also builds `github_ee`, `gitlab`, `go_bindata`, `godoc_vfs`, `google_cloud_storage`), and drops the build tags that gate nothing in the CLI (`crate`, `multistmt`, `shell`, `stub`, `testing`). Upstream's release binaries are built with all of these (`SOURCE` in its `Makefile`); without them, `-source` URLs like `s3://`, `gcs://` and `github://` don't work. The remote source drivers pull in the AWS and Google Cloud SDKs, increasing the closure size on x86_64-linux from 98.2 MiB to 110.6 MiB (+12.4 MiB; binary 59.0 to 71.5 MiB).

The derivation is modernized with `tag`/`hash`, `passthru.updateScript`, `meta.changelog`, and `passthru.tests` covering SQLite migrations (`up`/`down -all`) and CLI driver registration. `passthru.tests` and package builds pass on x86_64-linux, aarch64-linux, and aarch64-darwin (nixpkgs-review-gha).

Assisted by Antigravity (gemini-3.8-flash).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585881
base-commit: faaf1d59aed3a56c248925afb2202bcf9c024cfe
