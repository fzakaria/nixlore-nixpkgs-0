From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gatus: drop CAP_NET_RAW, which ICMP checks don't use
Date: Tue, 27 Oct 2026 08:15:45 +0000
Message-ID: <579580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579580
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit grants `CAP_NET_RAW` (ambient and bounding) for ICMP endpoints, but Gatus never uses it as the module runs it. Gatus only opens raw sockets when its effective UID is 0 ([`ShouldRunPingerAsPrivileged`](https://github.com/TwiN/gatus/blob/master/client/client.go)), and the unit is a `DynamicUser`. Otherwise it pings through unprivileged ICMP sockets, which NixOS allows for every group by default (`net.ipv4.ping_group_range = "0 2147483647"` in `network-interfaces.nix`).

The unit now has an empty bounding set and no ambient capability. An ICMP endpoint in `nixosTests.gatus` keeps ICMP checks covered.

I checked it in a separate three-node VM test with `icmp://127.0.0.1` and `icmp://::1` endpoints:

| Node | IPv4 | IPv6 |
| --- | --- | --- |
| new unit (no capabilities) | ✓ | ✓ |
| old `CAP_NET_RAW`, default sysctls | ✓ | ✓ |
| old `CAP_NET_RAW`, `ping_group_range = "1 0"` | ✗ | ✗ |

The last row shows that no setup loses anything: with unprivileged ICMP sockets closed, Gatus fails even with the capability. (`icmp://[::1]`, with brackets, fails on both of the first two nodes too: that's Gatus's URL parsing, unrelated to the capability.)

One setup changes. To run Gatus as root, where it does use raw sockets, add `CAP_NET_RAW` back to `CapabilityBoundingSet` in the same override.

I wrote the change and the tests with Claude Code (Claude Opus 5.5), and the commit's `Assisted-by:` trailer discloses it. I reviewed it myself, per the automation/AI policy.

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
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.gatus`, with the new ICMP subtest.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579580
base-commit: 200898b768eb6a20467a3b97835489f92e5c3f91
