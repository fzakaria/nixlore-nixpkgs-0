From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 16:33:56 +0000
Message-ID: <565284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`nixpkgs-update` has never been able to bump gvisor (see the [update logs](https://nixpkgs-update-logs.nix-community.org/gvisor/)). Every run ends with:

```
    [version] generic version rewriter does not support multiple hashes
    [golangModuleVersion]
    Hashes equal; no update necessary
```

`src.rev` is a raw commit on gVisor's synthetic `go` branch and is not derived from `version`, so the Go rewriter only rewrites the version string. `rev` is unchanged, the fetched source is identical, and the rewriter stops. That branch is generated from Bazel by `tools/go_branch.sh` and has no per-release tag, so the revision cannot be derived from `version`.

The static `fix-go-mod-tidy.diff` is also stale now (it no longer applies to `release-20260914.0`), so manual bumps fail too.

## Change

* Add `passthru.updateScript`: resolve the current `go` branch tip and the latest `release-*` tag, write `version`/`rev`, then run `nix-update gvisor --version=skip` to recompute `hash` and `vendorHash`. nixpkgs-update runs `passthru.updateScript` and skips the generic rewriters.
* Replace `fix-go-mod-tidy.diff` with a build-time `go mod tidy` in the fixed-output module derivation (`overrideModAttrs`), carrying `go.mod`/`go.sum` through the vendor directory and restoring them in `preBuild`. Same pattern as `legitify`; no patch to maintain per bump.

## Verification

* `gvisor.goModules` builds with the new mechanism; the resulting `go.mod` is byte-for-byte identical to the previous static patch.
* `vendorHash` was refreshed to match the new module output and the module derivation builds.
* `nixfmt`, `shellcheck` and `bash -n` clean.

## Disclaimer

This PR was authored by Deepseek V4.1 Flash following established update script conventions in nixpkgs, then subsequently tested by myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565284
base-commit: 44a91898084f46797b5fac650c7e8c9ac38c43d4
