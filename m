From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoModule: do not skip packages with excluded transitive imports
Date: Sat, 24 Oct 2026 22:00:04 +0000
Message-ID: <578530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578530
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When `go install <dir>` fails, `buildGoDir` searches the output for "no Go files" or "build constraints exclude all Go files". If any line matched, the builder skipped the package and the build continued. Thus the builder silently skipped packages that it can not build, and the build succeeded without their binaries.

## Change

`buildGoDir` now skips a package only if the directory in the message is the directory of that package. A package that has no Go files for the host platform is still skipped. The build now fails if a transitive import has no Go files for the host platform.

New tests in `pkgs/build-support/go/tests`:

- `skip-excluded-package`: a child package with `//go:build ignore` is skipped and the main binary is built.
- `transitive-excluded-import`: the main package imports a package with `//go:build ignore`, and the build must fail with the `imports ...: build constraints exclude all Go files in` message. With the old `module.nix` this test fails ("The builder did not fail, but a failure was expected!").

## Affected packages

I examined the build logs from cache.nixos.org of all `buildGoModule` packages at nixpkgs `901c54c08bdc` for transitive "no Go files" messages:

| Platform | Scanned | Did not evaluate |
| --- | --- | --- |
| x86_64-linux | 3100 of 3329 | 81 |
| aarch64-linux | 3117 of 3329 | 94 |
| aarch64-darwin | 2716 of 3330 | 476 |

cache.nixos.org has no build log for 310 of the drvs that are not scanned. The scan found 9 packages. Separate PRs to `master` fix them. Merge these PRs before this PR, or the packages fail to build:

- https://github.com/NixOS/nixpkgs/pull/578831 `vuls`: build with `GOEXPERIMENT=jsonv2` and Go 1.26. The output now contains `vuls` and `trivy-to-vuls`.
- https://github.com/NixOS/nixpkgs/pull/578832 `httptap`: limit platforms to Linux.
- https://github.com/NixOS/nixpkgs/pull/578833 `labctl`: limit platforms to Linux.
- https://github.com/NixOS/nixpkgs/pull/578834 `docker-slim`: build `cmd/slim-sensor` on Linux only.
- https://github.com/NixOS/nixpkgs/pull/578835 `adalanche`: exclude the Windows-only collector packages.
- https://github.com/NixOS/nixpkgs/pull/578836 `go-cover-treemap`: exclude the web UI, which is for `GOOS=js` only.
- https://github.com/NixOS/nixpkgs/pull/578837 `iam-policy-json-to-terraform`: exclude the web UI.
- https://github.com/NixOS/nixpkgs/pull/578838 `jd-diff-patch`: exclude the web UI.
- https://github.com/NixOS/nixpkgs/pull/578839 `plistwatch` (Darwin only): exclude `plait`, which imports `syscall/js`.

For all packages except `vuls`, the outputs do not change.

## Testing

On x86_64-linux, on top of `staging`, `tests.go` builds. With the old `module.nix`, `transitive-excluded-import` fails.

On `staging`, the tests of `iam-policy-json-to-terraform` fail without this PR: Go 1.27 changed an error message.

The change to `module.nix` rebuilds all `buildGoModule` packages, thus this PR targets `staging`.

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
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578530
base-commit: ca9ffc4c51f52a9d35c9d5d941d91e06a7af5057
