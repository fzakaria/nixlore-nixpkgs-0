From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Mon, 24 Aug 2026 11:53:14 +0000
Message-ID: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Bun to 1.4.2:

- https://bun.com/blog/bun-v1.3.14
- https://bun.com/blog/bun-v1.4.0
- https://bun.com/blog/bun-v1.4.1
- https://bun.com/blog/bun-v1.4.2

Downstream failures resolved:

- `kilo`: has been broken since July: https://github.com/NixOS/nixpkgs/issues/542516; failure unrelated with Bun update; original maintainer is unresponsive; marked as broken
- `cyberstrike`: original maintainers have only tested on `x86_64-linux` throughout its lifetime; breaks on all other platforms in practice; unrelated with Bun update; limited platform to `x86_64-linux` only
- `anytype`: Bun update changes `node_modules` installation to default to `pnpm`-style isolated linker, which changes `node_modules` shape and causes its FOD hash mismatch. This is a development-time behavioral change that doesn't impact building or runtime. Hash can be safely updated.
- `zerobyte`: same as `anytype`.
- `omp`: same as `anytype`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests] (not applicable).
  - [ ] [Package tests] at `passthru.tests` (none of the touched packages have passthru tests).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (not applicable)
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (not major)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. (not applicable)
  - [ ] Module update: when the change is significant. (not applicable)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556047
base-commit: 357a2d91de6a33ea893b200f480e5f9db1b0a7f5
