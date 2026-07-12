From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Sun, 12 Jul 2026 18:52:01 +0000
Message-ID: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Since 1.22.1 you can run private Syncthing Relays](https://docs.syncthing.net/users/strelaysrv.html#access-control-for-private-relays), by configuring a secret token that clients must pass when connecting. When the token is not provided, the relay will refuse traffic.

### Disabling status API

[From the project documentation](https://github.com/syncthing/syncthing/blob/527703390608d743788f464ada8d422bfa933993/cmd/strelaysrv/README.md):

> `strelaysrv` will also expose a /status HTTP endpoint on port 22070, which is used by the pool servers to read metrics of the `strelaysrv`, such as the current transfer rates, how many clients are connected, etc. If you wish this information to be available you may need to port forward and allow it through your firewall. This is not mandatory for the `strelaysrv` to function, and is used only to gather metrics and present them in the overview page of the pool server.

> If you wish to disable the /status endpoint, provide -status-srv="" as one of the arguments when starting the strelaysrv.

This makes `statusListenAddress` and `statusPort` nullable. If both are set to `null`, it disables the status API.

### A new option for the token

To set the token, the only option is through the CLI argument `-token`. The `token` Nix option accepts a file that will be loaded into the Systemd service through `LoadCredential` and read and passed through the CLI flag. This has the downside of showing the token in plain text when doing `sudo systemctl status syncthing-relay.service`, but I couldn't find a better solution. I would be happy to change this if there is some other better/more secure approach.

---

**Side note**: It's my first time contributing to Nixpkgs. I have tried to read all the relevant documentation and follow best practices, but I will probably miss or not know obvious stuff, so I might need some hand-holding.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/541149
base-commit: 70b03b27a19d55935ad9ed19f705f66878476263
