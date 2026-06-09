From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] macos-instantview: 3.22R0002 -> 3.24R0004
Date: Tue, 09 Jun 2026 19:27:31 +0000
Message-ID: <530053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530053
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update macos-instantview to V3.24 R04, the current recommended Silicon Motion release for macOS 13 Ventura through macOS 26 Tahoe.

Also fixes two install issues in the initial packaging:
- Copy only `*.app` from the extracted DMG (the old `cp -r extracted/*` left a broken `Applications` symlink in the store path)
- Set `dontFixup = true` so bundled helper scripts keep `#!/bin/sh` instead of being rewritten to a nix-store bash

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - Built with `nix build --impure .#macos-instantview` (unfree)
  - Launched `macOS InstantView.app`; process started and code signature verified (Developer ID, notarized)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


Made with [Cursor](https://cursor.com)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530053
base-commit: 1cc5ff682cff32cc97d90fce9bc262b5bff3b019
