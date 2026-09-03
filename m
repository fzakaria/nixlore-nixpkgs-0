From: "fred21O4" <fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wireguard: add options for nameserver and namespace used for peer endpoint resolution
Date: Thu, 03 Sep 2026 04:25:06 +0000
Message-ID: <559371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559371
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it is impossible to use a domain for a peer, when that peer is also used for dns/system traffic.
This is due to the current implementation doing endpoint resolution using system dns and in the same namespace as the wireguard interface.
This change adds options to control what dns nameserver and network namespace is used to resolve a peers endpoint
This allows using the wireguard network namespace approach outlined on wireguards website: https://www.wireguard.com/netns/
I have implemented this in a way such that if the new options are unset/null it will behave the same as it does currently: resolve in the wireguard interface namespace using system dns nameservers.

I have tested this change in the following configurations:
- Normal setup, with none of the new options set, and no socketNamespace or interfaceNamespace.
  Tested with both ip address and domain as endpoint, in both cases peer endpoint is set correctly.
  if peer is used as system dns server, needed endpointDNS to use different dns server,
  this worked as long as traffic to this nameserver is not routed through wireguard.
- Namespace setup, with socketNamspace="outside"  interfaceNamespace = "init"; endpointDNSNamespace = "outside"
  endpoint was resolved and set correctly.
- Container setup, socketNamespace = "container" interfaceNamespace = null endpointDNSNamespace = null
  Peer endpoint is resolved with system nameserver from inside the container namespace, if the namespace has its own /etc/resolv.conf this would be used, e.g. adding an override in /etc/netns/\<namespace\>/resolv.conf
  Same as the normal setup in that the traffic to the nameserver needs to not be routed through wireguard

I'm not 100% sold on the option names, but couldn't think of anything better
Suggestions welcome

Fixes #169128

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559371
base-commit: e697c5f2e01ef4491a0f5df6639b6c15b61bd6b9
