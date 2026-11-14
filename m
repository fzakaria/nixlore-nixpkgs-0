From: "Rimapus" <Rimapus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnupg: add scdaemon settings option
Date: Sat, 14 Nov 2026 21:12:14 +0000
Message-ID: <588351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588351
X-GitHub-Login: Rimapus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `programs.gnupg.scdaemon.settings` and generate `/etc/gnupg/scdaemon.conf` from it. This mirrors `programs.gnupg.agent.settings` and lets users set options such as `disable-ccid` declaratively.

Boolean values render as bare flags, since scdaemon options like `disable-ccid` do not take an argument.

Related: #184493 (a different approach that disables CCID automatically when pcscd is enabled).

AI assistance: I used OpenCode with DeepSeek V4.1 Flash Free to draft the module change and test. I reviewed the diff and ran the NixOS test.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588351
base-commit: 5cb9b4ca64a8e372531e9fbaedcecfda00390a53
