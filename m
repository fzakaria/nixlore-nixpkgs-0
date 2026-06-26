From: "angusb93" <angusb93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mise: skip setuid-preservation test on darwin too
Date: Fri, 26 Jun 2026 18:27:16 +0000
Message-ID: <535763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535763
X-GitHub-Login: angusb93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `oci::layer::tests::preserve_metadata_dir_layer_keeps_special_permission_bits` test asserts that setuid/setgid/sticky bits survive a metadata-dir layer round-trip. Nix's build sandbox strips these bits, so the test was already skipped — but only under `lib.optionals stdenv.hostPlatform.isLinux`.

The Darwin build sandbox rejects setting setuid bits for the same build-user-isolation reason, so the test also fails on `aarch64-darwin`:

```
thread 'oci::layer::tests::preserve_metadata_dir_layer_keeps_special_permission_bits' panicked at src/oci/layer.rs:712:17:
assertion `left == right` failed: mode for bin/helper
  left: 493
 right: 2541
```

This widens the existing guard from `isLinux` to `isLinux || isDarwin` so the skip applies on Darwin too, keeping the skip scoped to the sandboxed platforms where it is needed.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI disclosure

This change was prepared with assistance from Claude Code (Claude Opus 4.8): it identified the sandbox cause, drafted the one-line `checkFlags` change, and wrote this summary. I reviewed and verified it — `mise` failed at the check phase on aarch64-darwin without the change and builds to completion with it. The commit carries an `Assisted-by:` trailer per the automation/AI policy.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535763
base-commit: b499775d5361ca02f766bb8be544a46207f60233
