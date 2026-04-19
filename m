From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tmuxPlugins.agent-usage: init at 0.1.4
Date: Sun, 19 Apr 2026 05:44:17 +0000
Message-ID: <511310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511310
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds [`tmux-agent-usage`](https://github.com/raine/tmux-agent-usage) — a tmux plugin that displays AI coding agent (Codex, Claude) rate-limit usage in the status bar.

- `agent-usage` (new, in `pkgs/by-name/ag/agent-usage`): the Rust CLI that queries each provider and renders a status snippet.
- `tmuxPlugins.agent-usage` (new, in `pkgs/misc/tmux-plugins/tmux-agent-usage`): wraps the upstream tmux plugin and points `status.sh` at `agent-usage` via `wrapProgram`.

Upstream's plugin script auto-downloads a prebuilt binary at runtime when `agent-usage` isn't on `PATH`; this is unwanted in a Nix-packaged plugin, so `skip-auto-install.patch` strips that block.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality: ran `result/share/tmux-plugins/agent-usage/bin/status.sh codex --tmux` and confirmed it invokes the wrapped `agent-usage` and produces tmux status output.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511310
base-commit: a3854adcaf99548d2a7b3bb72710a0b7d100c63f
