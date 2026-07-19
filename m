From: "tbracquart" <tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 07:50:26 +0000
Message-ID: <543442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `programs.kdeconnect.openFirewall`, allowing the firewall ports
(1714-1764) to be opened independently of installing the package.

This is useful when the `kdeconnect-kde` package itself is managed
elsewhere (e.g. via Home Manager), and only the system-level firewall
rule is still needed here — currently, enabling the firewall rule
requires also installing the system package, even if it's unused.

Defaults to `true`, so existing configurations are unaffected.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543442
base-commit: 5e06d52d1afc9630c1d4481341562ce50cd99772
