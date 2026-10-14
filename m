From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {net,free}bsd.compat: claim the hosts each one supports
Date: Wed, 14 Oct 2026 02:03:08 +0000
Message-ID: <573846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573846
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BSD package sets' `compat` is only needed when the host platform is not their own BSD. `compat` exists so the BSD's build tools can run elsewhere, and thereby cross compile to that BSD. On the BSD itself it doesn't make sense, and isn't needed either.

`compatIfNeeded` is used to depend on it only if needed, but if one does so anyway, it should fail at eval time, rather than trying to build `compat` and failing then. Do this in `meta.platforms`.

NetBSD's `compat` said nothing in `meta`, so it could still be asked for on a NetBSD host, where it fails deep in the build. Claim every Unix but NetBSD; Hydra already builds it on Darwin as well as Linux.

FreeBSD's was restricted to Linux, but it carries the include shims for both hosts FreeBSD's `tools/build/cross-build` supports, Linux and macOS (`cross-build/include/{linux,darwin}`), so claim both.

OpenBSD's headers are glibc shims; e.g. `<sys/types.h>` includes `<sys/sysmacros.h>`, which macOS lacks. So it stays Linux-only.

Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573846
base-commit: 69bdfefd9d44b37afb7ad8ebc9a4ca2048b4d83e
