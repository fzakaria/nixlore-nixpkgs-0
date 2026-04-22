From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/test-driver: drop `/dev/net/tun` requirement for vm <-> container communication
Date: Wed, 22 Apr 2026 06:01:20 +0000
Message-ID: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a POC: just looking for high level feedback right now.

With these changes, I am able to run `nix-build -A nixosTests.nixos-test-driver.containers` *without* exposing `/dev/net/tun` in my nix sandbox.

<hr />

`vde_plug2tap` allows communication between our QEMU VMs (connected via `vde_switch`) and our systemd-nspawn containers (connected via Linux bridge interfaces). Unfortunately, it requires `/dev/net/tun` to create a TAP interface to hook into the bridge interfaces. `/dev/net/tun` is not normally present in the nix build sandbox, and folks have raised security concerns about making it available. TODO: citation needed, all I have right now is [this](https://github.com/NixOS/infra/issues/987#issuecomment-4261612652).

Here I've put together a proof of concept of an alternate implementation of `vde_plug2tap` that uses raw sockets instead of TAP interfaces. I haven't been able to find an existing project that does this, probably because it's unusual to be in a situation where you can create raw sockets (which requires root), but you cannot create TAP interfaces. From [Universal TUN/TAP device driver]:

> There’s no harm in allowing the device [`/dev/net/tun`] to be
> accessible by non-root users, since CAP_NET_ADMIN is required for
> creating network devices or for connecting to network devices which
> aren’t owned by the user in question.

[Universal TUN/TAP device driver]: https://www.kernel.org/doc/html/latest/networking/tuntap.html

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512268
base-commit: 09fd75dddee9a157e45e647418aa5f179f658b75
