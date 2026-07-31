From: "stuckj" <stuckj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-update-notifier: init at 0.9.2
Date: Fri, 31 Jul 2026 05:07:56 +0000
Message-ID: <547638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547638
X-GitHub-Login: stuckj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A system-tray update notifier for flake-based NixOS, in the spirit of Ubuntu's
update-notifier: it checks periodically for flake input updates, notifies when
some are available, shows what would change, and applies them on request.

- Upstream: https://github.com/stuckj/nixos-update-notifier
- Rust. Two binaries in one output: the daemon/CLI and a GTK4 client it re-execs
  for its windows. Only the GTK crate links C libraries; the daemon and the core
  logic are pure Rust (ksni, zbus, tokio), which is what lets their tests run on a
  bare runner.
- Tests run in `checkPhase` — 47 pass. Two integration tests need a real `nix`
  daemon and are `#[ignore]`d, so they're skipped in the sandbox rather than
  failing it.
- `nix`, `nixos-rebuild` and `pkexec` are deliberately **not** dependencies. They
  must come from the running system: bundling a second `nix` would evaluate and
  rebuild with a different one than the one that owns the store.
- `dontWrapGApps = true` with a manual `wrapProgram` per binary, because the two
  need different things — the GTK client needs the GApps environment (schemas,
  icon themes), the daemon only needs `coreutils` on PATH. The automatic hook
  would double-wrap the daemon for nothing.
- The tray icon is a StatusNotifierItem, which is what works on Wayland
  compositors such as KDE Plasma 6; `meta.platforms` is Linux, matching that and
  `nixos-rebuild`.

I am the upstream author and am adding myself to `maintainers/maintainer-list.nix`
in this PR.

Assistance disclosure, per the Automation/AI policy: the derivation was drafted
with Claude Code (model Claude Opus 5). I have reviewed it, understand it, and
verified it builds and behaves correctly; the same disclosure appears as an
`Assisted-by:` trailer on the commit.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/547638
base-commit: 0c3c5e4e49f9102eeef7457031a2af79236e43be
