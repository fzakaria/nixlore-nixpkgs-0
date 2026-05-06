From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/console: build xkb-console-keymap on build platform
Date: Wed, 06 May 2026 10:13:26 +0000
Message-ID: <517253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517253
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.runCommand` produces a derivation with `system = stdenv.hostPlatform.system`. In a cross build (`nixpkgs.crossSystem` set, or any build host that differs from the target host) the assembly drv is host-platform — the build host cannot realise it without binfmt or a remote builder.

The body already invokes `${pkgs.buildPackages.ckbcomp}/bin/ckbcomp` (build-platform binary), and the output is an arch-independent text keymap consumed by systemd-vconsole-setup at first boot. Switching the runner to `pkgs.buildPackages.runCommand` keeps the assembly on the build platform alongside the binary it executes.

In a native build `pkgs.buildPackages == pkgs`, so the derivation is referentially identical (same hash, same content). Verified locally:
- Native eval and build (x86_64-linux) produce a valid console keymap.
- Cross eval (`localSystem = x86_64-linux; crossSystem = aarch64-linux`) now emits `system = x86_64-linux` instead of `system = aarch64-linux`.

`nixpkgs-review-gha` run: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25429530875 — passed on x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable: N/A — single-line cross-build idiom correction; output is identical text on native (verified by drv hash equality on x86_64-linux).
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517253
base-commit: fb256053d2781f68b79e443b3c4d7215de33cbf6
