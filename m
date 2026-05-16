From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sat, 16 May 2026 16:28:56 +0000
Message-ID: <521006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump netplan version from `0.106.1` to `1.2.1`, to access modern features (current nixpkgs release is from May 26, 2023)

Upstream provides no dedicated changelog, but the changes may be checked for each version [in the releases page](https://github.com/canonical/netplan/releases).

Changes I have made:
- Build system: the Makefile stopped propagating options. Meson now accesses them through pkgconfig
- Add new required build dependencies
- Surfaced an implicit dependency, `iproute2` (netplan can call `ip` as a subprocess)
- Netplan moved from writing units to `/run/systemd/system/` itself, to having a systemd generator write them on every `systemd daemon-reload`. This implies:
  * On NixOS systems: setting `systemd.packages = [ pkgs.netplan ];` is now required for netplan to work on NixOS
  * On other systems: the package cannot fully work, due to its deeper systemd integration. However, even there it can still be used as a passive generator: `netplan generate`

## Testing instructions

Prerequisites on NixOS, in `configuration.nix`:
- Add `systemd.packages = [pkgs.netplan];`
- Enable one of the netplan backends: either `networkd` (`networking.useNetworkd = true`) or NetworkManager
```
$ mkdir -p /run/netplan
$ cat > /run/netplan/10-vrf.yaml <<EOF
network:
  version: 2
  vrfs:
    netplan:
      interfaces:
      - netplan-lo
      table: 130
  dummy-devices:
    netplan-lo:
      addresses:
      - "fd00::feed:cafe/32"
EOF
$ chmod 0600 /run/netplan/10-vrf.yaml
$ netplan --debug apply
$ ip addr show dev 'netplan-lo'    # Display the interface that netplan created, check that it's a child of interface 'netplan'
```
## Things done

- Built on platform:
  - [x]  x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/521006
base-commit: eca1aae7e2476668736004a579044d4910feb9ff
