From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nordvpn: 5.3.0 -> 5.4.0
Date: Tue, 08 Sep 2026 11:31:33 +0000
Message-ID: <561230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561230
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nordvpn: 5.3.0 -> 5.4.0

https://github.com/NordSecurity/nordvpn-linux/releases/tag/5.4.0

Refreshed `pkgs/by-name/no/nordvpn/pubspec.lock.json` from upstream
`gui/pubspec.lock` (5.4.0). Leaving the 5.3.0 lock makes the Flutter GUI
fail to compile (Riverpod generated sources).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests
  - [ ] Package tests at passthru.tests
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran nixpkgs-review on this PR
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking
- NixOS Release Notes
  - [ ] Module addition
  - [ ] Module update
- [x] Fits CONTRIBUTING.md / pkgs/README.md
- [x] Follows the automation/AI policy

Tested on x86_64-linux without switching the host generation (host stays on 5.3.0):
nix build --impure .#nordvpn
./result/bin/nordvpn version
→ NordVPN Version 5.4.0
binaries: nordvpn, nordvpnd, nordvpn-gui, norduserd
Throwaway QEMU VM from this branch (`services.nordvpn.enable`, SSH as alice):
nordvpn version → 5.4.0
systemctl is-active nordvpnd → active
which nordvpn-gui → /run/current-system/sw/bin/nordvpn-gui
Did not log in or run connect/disconnect.

Assisted-by: Grok 4.6 (xAI).
The version and hash changes themselves come from
`nix-shell maintainers/scripts/update.nix` and upstream `gui/pubspec.lock`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561230
base-commit: 755bf4f8a235a8511528cc2de791075a4ba58e3f
