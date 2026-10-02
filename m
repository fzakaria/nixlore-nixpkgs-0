From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/resolved: set networkmanager.dns with mkDefault
Date: Fri, 02 Oct 2026 19:41:40 +0000
Message-ID: <569556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569556
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolved.nix sets `networking.networkmanager.dns` with a plain definition, so with resolved enabled a plain `networking.networkmanager.dns = "none"` fails with "conflicting definition values" and needs `lib.mkForce`, the error from #219438. This sets it with `mkDefault`. The default stays `"systemd-resolved"`.

On my machine, DNS servers from DHCP have to stay out of resolved. That takes `dns = "none"` together with `settings.main."systemd-resolved" = false`; the second is a plain setting, the first currently needs `lib.mkForce`.

Checked by evaluation on x86_64-linux; the only thing built was the generated NetworkManager.conf:
- with `networking.networkmanager.dns = "none"`, the old module fails with the conflict error; the new one evaluates, and NetworkManager.conf gets `dns=none`;
- with no override, a minimal configuration with resolved and NetworkManager evaluates to the same toplevel `.drvPath` before and after, and NetworkManager.conf keeps `dns=systemd-resolved`;
- my own configuration, which has `lib.mkForce "none"`, evaluates to the same system with either module.

`nix-build ci -A fmt.check`: 0 files changed.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569556
base-commit: 7ff57dabda50a2a8d812b5fe9d32f4597b4c3e0c
