From: "helpimnotdrowning" <helpimnotdrowning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] powershell: Fix crash on sudo, un-preset $TERM
Date: Sun, 26 Apr 2026 04:32:06 +0000
Message-ID: <513585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513585
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Fix crash on `sudo pwsh` within PowerShell since it would set `$PATH` to `$PSHOME:$PATH` at startup and make `which pwsh` resolve to the non-wrapped `share/powershell/pwsh` instead of the wrapped `bin/pwsh`. `share/powershell/pwsh` is now wrapped and also copied to `bin`.

Also remove preset `$TERM` since it doesn't seem to have any positive effect, only reducing colors shows by certain cmdlets like `Write-Host`.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

(I was unable to run `nixpkgs-review` since it would OOM and die)

Fixes #510681
Fixes #499049

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513585
base-commit: be077cc58bf4305e08c1a0b04a0bb0b94ee9f991
