From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gs1200-exporter: add updateScript
Date: Wed, 29 Jul 2026 11:25:43 +0000
Message-ID: <547059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547059
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
- Added `passthru.updateScript = nix-update-script { }` so the package can be auto-updated
- Removed the `postPatch` pinning `go.mod`'s `go` directive to 1.26.3 — nixpkgs' `go` is now 1.26.5, newer than upstream's declared 1.26.4, so the patch is no longer necessary
- Verified `nix build .#gs1200-exporter` succeeds and `nix-update gs1200-exporter --version=skip` runs cleanly

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- [x] Follows the [automation/AI policy].
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Assisted-by: Claude Sonnet 5 (Anthropic), used to help draft and verify the `passthru.updateScript` addition and confirm the `postPatch` was no longer needed.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547059
base-commit: a2c76aa3a15acf1657edf320bf0c861dac0d6b55
