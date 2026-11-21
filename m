From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dhcpcd: 10.3.2 -> 10.5.2
Date: Sat, 21 Nov 2026 13:46:39 +0000
Message-ID: <591315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed and tested this code, which I prepared with Claude Code.

I'm taking over #562813, and credit Freax13 for the two commits.

## Changes

- Update dhcpcd to 10.5.2, including the `readGroup` review fix.

## Validation

- dhcpcd: package build, five passthru tests, eight scripted NixOS tests, the new `dhcpReadGroup` test, and a 26.05 backport build.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---

Ref: #562813
Ref: https://github.com/NixOS/nixpkgs/pull/562813#discussion_r4623480190

Upstream `dhcpcd.conf(5)` at v10.5.2 (https://github.com/NetworkConfiguration/dhcpcd/blob/v10.5.2/src/dhcpcd.conf.5.in):

> controlgroup group
> Members of this user group can control dhcpcd, including but not limited to stopping and starting interfaces.

> readgroup group
> Members of this user group can read dhcpcd interface configuration.

Upstream v10.5.0 (https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v10.5.0):
```text
* IPv6ND: Free routeinfo when it expires by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/670
* DHCPv6: Prefix exclude option can be 17 octets by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/671
* DHCPv6: When deprecating addresses, restart on prefix deletions by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/672
* control: Avoid hangup in the recvdata path by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/669
* control: remove unprivileged socket by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/680
```
Upstream #680 (https://github.com/NetworkConfiguration/dhcpcd/pull/680):

> Instead workout credentials from the connected socket by getpeereid(2).
> Add `readgroup` to dhcpcd.conf which controls who can read interface data from the control socket.
> Each control socket command will now return an errno after the command has been processed to indicate the result of the command - for example EPERM.
> Remove the limit of only one connected control client.
>
> This is a breaking change for socket consumers.

Upstream v10.5.1 (https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v10.5.1):
```text
* DHCP: Only send the rapid commit option when configured to by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/694
* DHCP6: Mirror the prior DHCP rapid commit fix to DHCPv6 by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/695
* DHCP: script reason should be RELEASE on RELEASE, not STOP by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/701
* control: Harden the socket at the fs level by @rsmarples in https://github.com/NetworkConfiguration/dhcpcd/pull/705
```
Upstream v10.5.2 (https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v10.5.2):
```text
* IPv6: Allocate the interface state before adding a static address by @Hojun-Cho in https://github.com/NetworkConfiguration/dhcpcd/pull/711
```
CVE records (https://www.cve.org/CVERecord?id=CVE-2026-56113, https://www.cve.org/CVERecord?id=CVE-2026-56114, https://www.cve.org/CVERecord?id=CVE-2026-56116, https://www.cve.org/CVERecord?id=CVE-2026-56117):

> dhcpcd through 10.3.2, fixed in commit 5733d3c, contains a heap use-after-free vulnerability that allows unauthenticated same-link attackers to crash the daemon by sending a crafted DHCPv6 RENEW reply with RFC6603 OPTION_PD_EXCLUDE and both preferred and valid lifetimes set to zero.

> dhcpcd through 10.3.2, fixed in commit 2f00c7b, contains a one-byte stack out-of-bounds write vulnerability in dhcp6_makemessage() in src/dhcp6.c that allows unauthenticated same-link attackers to write beyond a fixed local buffer by serializing an oversized RFC6603 OPTION_PD_EXCLUDE option body.

> dhcpcd through 10.3.2, fixed in commit 708b4a5, contains a memory leak vulnerability in the IPv6 Router Advertisement route information handling that allows an unauthenticated same-link attacker to cause denial of service by sending crafted Router Advertisements.

> dhcpcd through 10.3.2, fixed in commit 78ea09e, contains a heap use-after-free vulnerability in the control socket handling within src/control.c that allows local unprivileged attackers to trigger memory corruption when privilege separation is disabled.

Security tracker: #534921

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591315
base-commit: fa0d03b83beabefc72a86ce592160ff533c05cb5
