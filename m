From: "Harry-kp" <Harry-kp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vortix: init at 0.5.2
Date: Sun, 27 Sep 2026 17:29:20 +0000
Message-ID: <567566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567566
X-GitHub-Login: Harry-kp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #567468, which GitHub closed after an accidental history-less force-push; the change is the same, plus `__structuredAttrs = true` for nixpkgs-vet (NPV-166).

Adds [vortix](https://github.com/Harry-kp/vortix), a terminal UI and CLI for managing WireGuard and OpenVPN tunnels on Linux and macOS: several tunnels at once, a kill switch, split-tunnel routing and DNS, and live telemetry. I'm the upstream author and add myself as maintainer.

- Built with `rustPlatform.buildRustPackage` from the release tag, limited to the `vortix` package (the workspace's other member is a dev-only xtask).
- `doCheck = false`: the test suite reads and writes the invoking user's config directory, which the sandbox does not provide. `versionCheckHook` checks the installed binary.
- Runtime: vortix drives `wg-quick` and `openvpn` from `PATH` and needs root to change routes, DNS and the firewall, so the protocol tools come from the system configuration rather than being wrapped in.

**AI disclosure:** the package expression, the maintainer entry and this description were written with Claude Code (Claude Opus 5.5); both commits carry an `Assisted-by:` trailer. They were verified by building the package with Nix on aarch64-darwin (hashes computed by the build) and `versionCheckHook`. I have reviewed it.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` (on #567468, the same package before `__structuredAttrs`; aarch64-darwin: 1 package built, `vortix`). The final expression was rebuilt locally with `nix build` and passes `versionCheckHook`. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567566
base-commit: 7276cb9606b276cc01b488cd60498265f42fcd7e
