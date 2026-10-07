From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] tailscale{,-gitops-pusher,-nginx-auth}: 1.102.5 -> 1.104.1; split and re-enable tests
Date: Wed, 07 Oct 2026 23:48:00 +0000
Message-ID: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://tailscale.com/changelog
Diff: https://github.com/tailscale/tailscale/compare/v1.102.5...v1.104.1

- `go.mod` now requires Go >= 1.27.1, so all three packages build with `buildGo127Module`.
- New tests in `misc/git_hook/githook` build a scratch git repository, so `gitMinimal` is added to `nativeCheckInputs`. The tests are fully local and need no network.

## Split the Go tests

`passthru.tests.tests` ran every Go test in one derivation. It was slow, and a single flaky test meant rerunning everything. buildGoModule's check phase also stops at the first failing package, so each attempt only showed one failure.

The tests are now split into one derivation per large directory: `go-client`, `go-cmd`, `go-control`, `go-derp`, `go-drive`, `go-feature`, `go-ipn`, `go-k8s-operator`, `go-kube`, `go-net`, `go-ssh`, `go-tsnet`, `go-tstest`, `go-tsweb`, `go-types`, `go-util`, `go-wgengine`, and `go-cmd-testwrapper`.

`go-other` covers every other package, so a new upstream directory is still tested.

Each derivation skips building the binaries and runs one `go test` over its packages, so every failure is reported at once. The main package's output is unchanged by the split.

If you review commit-by-commit, I did a refresh on the skipped tests and re-enabled those that are fixed upstream.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571544
base-commit: cf9005753f893ec27a5835373c4f0ed14299b263
