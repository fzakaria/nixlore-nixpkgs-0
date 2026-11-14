From: "Rimapus" <Rimapus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnupg: render agent boolean settings as flags
Date: Sat, 14 Nov 2026 21:25:22 +0000
Message-ID: <588356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588356
X-GitHub-Login: Rimapus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix `programs.gnupg.agent.settings` rendering boolean flags as `flag true`. gpg-agent expects bare keywords for flag options, so configurations such as `disable-scdaemon = true;` produced an invalid `/etc/gnupg/gpg-agent.conf` and gpg-agent failed to start.

The option now uses the same boolean-aware formatter proposed for scdaemon and dirmngr in #588351 and #588354. Booleans render as bare flags, and repeated keys are supported. The example also shows a boolean flag, which addresses #271436.

Resolves #488448.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/588356
base-commit: 5cb9b4ca64a8e372531e9fbaedcecfda00390a53
