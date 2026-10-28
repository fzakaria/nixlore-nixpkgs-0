From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nordvpn: order nordvpnd after its socket
Date: Wed, 28 Oct 2026 13:28:55 +0000
Message-ID: <580056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580056
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Requires = "nordvpnd.socket"` sat in `serviceConfig`, so it ended up in `[Service]`, where systemd ignores it (`Unknown key 'Requires' in section [Service], ignoring`). Without a dependency on or ordering against its socket, and with `wantedBy = [ "default.target" ]`, activation could start `nordvpnd` before `nordvpnd.socket`. The socket then refused to start (`Socket service nordvpnd.service already active, refusing`) and `nixos-rebuild switch` failed. This moves it to `requires`/`after` at the unit level.

Reproducer: `systemctl stop nordvpnd.socket nordvpnd.service && systemctl start nordvpnd.service` leaves the socket inactive before this change and active after it.

This touches the same module as #576413.

AI disclosure: the change, commit message and this description were drafted with Claude Code (Opus 5.5); I reviewed them and tested as below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - Also tested on my machine: `switch-to-configuration test` to a system with this change, the reproducer above, and reverting.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580056
base-commit: 14f123f100bb51869fdc90aea657f1fee800b26b
