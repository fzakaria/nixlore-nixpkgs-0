From: "ekovshilovsky" <ekovshilovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] op-forward: init at 1.0.2
Date: Sat, 17 Oct 2026 00:04:00 +0000
Message-ID: <575047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575047
X-GitHub-Login: ekovshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: op-forward, a Go daemon and client that forward 1Password CLI (op) commands across SSH boundaries so biometric unlock (Touch ID) happens on the host while op works inside headless VMs and containers.

- Upstream: https://github.com/ekovshilovsky/op-forward
- Built with buildGo127Module because go.mod requires go >= 1.27.2.
- Also adds myself (upstream author) to the maintainer list.

Two upstream portability fixes were made as part of this packaging so the full test suite passes in the sandbox with no skips: the generated op shim now uses a POSIX sh shebang instead of bash (which also fixes the shim on NixOS and Alpine), and test fixtures resolve the sleep binary from PATH instead of hardcoding /bin/sleep. Both shipped in v1.0.1/v1.0.2.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox))
  - [ ] sandbox = relaxed
  - [x] sandbox = true
- [x] Tested, as applicable:
  - package tests run as part of the build (full upstream Go test suite, no skips)
- [ ] Tested compilation of all packages that depend on this change using `nixpkgs-review` (new package, no dependents)
- [x] Tested basic functionality of all binary files (`op-forward version`, proxy exit-code contract against an unreachable daemon)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575047
base-commit: 1284700c8841cc34f8a7ce46731016692196f61d
