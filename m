From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Wed, 12 Aug 2026 16:55:09 +0000
Message-ID: <551948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scionproto/scion/compare/v0.12.0...v0.15.1

- Exclude `private/underlay/ebpf` from build, which requires development build mode.
- Set `__structuredAttrs`
- Set `__darwinAllowLocalNetworking`, for tests
- Upstream adjusts the test suite with longer timeouts[^1] and excluding a
time-sensitive test (`TestAcceptLoopParallelism`[^2]) when running in CI, which
it detects by checking the environment for the presence of the `CI`
environment variable.  Parameterize this via `ciMode` attr, which the
caller can override if they wish to build and run the tests locally.

[^1]: https://github.com/scionproto/scion/blob/bb10ec5e2e60c2691ae4e93f821f66e93272688a/pkg/grpc/dialer_test.go#L128-L130
[^2]: https://github.com/scionproto/scion/blob/bb10ec5e2e60c2691ae4e93f821f66e93272688a/pkg/snet/squic/net_test.go#L43-L46

See https://github.com/NixOS/nixpkgs/pull/460012#issuecomment-3508040671
Tests seem to be working ok now.

Ref: https://github.com/ngi-nix/projects/issues/73

This work is done as part of Summer of Nix 2026.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551948
base-commit: 539a8b46da25226c3f06ec536c7e33e909c7f792
