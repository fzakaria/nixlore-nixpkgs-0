From: "cRolandoJr" <cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] boundary-desktop: init at 2.6.3
Date: Wed, 30 Sep 2026 15:47:44 +0000
Message-ID: <568712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568712
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `boundary-desktop`, the official desktop client for HashiCorp Boundary.

The sibling CLI (`boundary`) is already in nixpkgs under the same BSL 1.1
license; this is the GUI client from the same vendor, distributed only as a
prebuilt `.deb`, so the derivation unpacks it and relies on `autoPatchelfHook`.

Two upstream quirks handled in the derivation:

- `chrome-sandbox` ships setuid, which the Nix store does not permit. The
  archive is extracted with `--no-same-permissions` and the wrapper passes
  `--no-sandbox`.
- The `.deb` installs `bin/boundary-desktop` as a symlink; it is replaced with
  a `makeWrapper` wrapper that also sets `NIXOS_OZONE_WL` and
  `ELECTRON_OZONE_PLATFORM_HINT=wayland`.

I have been running this derivation as an out-of-tree package in my own NixOS
configuration; this PR is the same build adapted to nixpkgs conventions
(`by-name` layout, `finalAttrs`, SRI hash, `sourceProvenance`, `runHook` phases).

Upstream: https://developer.hashicorp.com/boundary/docs/api-clients/desktop

### AI disclosure

Per the [automation/AI policy], both commits carry an `Assisted-by:` trailer.
Claude Code (model `claude-opus-5`) was used to adapt my existing derivation to
nixpkgs conventions — the `meta` block, `sourceProvenance`, the `finalAttrs`
conversion and the `runHook` phases — and to draft this pull request summary.
The original packaging work (unpack strategy, dependency set, wrapper) is my
own, and I reviewed every line of the diff before opening this PR.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568712
base-commit: 3e8b3bb15ae7c179e9d33e3a37cbd7eaafc90ac3
