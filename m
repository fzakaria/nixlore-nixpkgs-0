From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/iscsi-root-initiator: support systemd stage 1
Date: Sun, 26 Jul 2026 12:26:29 +0000
Message-ID: <545932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545932
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripted initrd is no longer the default and is slated for removal in 26.11 (https://github.com/NixOS/nixpkgs/issues/287308),
but boot.iscsi-initiator asserted against systemd stage 1, leaving no supported
way to boot from iSCSI root.

Add a systemd stage 1 code path that runs iscsid and the target login as real
units ordered on the dependency graph (network-online.target -> iscsid ->
iscsi-login -> initrd-root-device.target -> sysroot.mount), rather than a
one-shot script in preLVMCommands. This also removes the race the scripted path
has between iSCSI login and DHCP, since networkd ordering is a real dependency
instead of an enumerate-at-an-instant loop.

Initrd networking itself is left to boot.initrd.network.enable and networkd,
configured from the `ip=` kernel parameter or the networking.* options, so the
module only owns the iSCSI session.

Worth noting - if dhcp is used both initrd and stage2 boot need to use the same mac to get same IP (or bad things happen :tm:) i.e. `dhcpV4Config.ClientIdentifier = "mac";` on given device makes sure they don't generate different client IDs. Not sure how to best communicate - we could add an assertion/warning.

The scripted path is unchanged and no module options were added, removed or
renamed. Add a nixos test covering the systemd stage 1 case: one node exports a
LUN, another installs onto it, and a third boots from it with a systemd initrd.

Note that there's already https://github.com/NixOS/nixpkgs/pull/263417 but it's been almost 3 years. Approach is similar, I didn't touch multipath since I have don't use it and it's harder for me to validate.

TODO:
- [x] Test in my homelab confirmed
- [ ] Not sure how to communicate `networkConfig.KeepConfiguration = "yes";` requirement in stage2 so things don't get disrupted?
- [ ] Shall we wipe the scripted config completely? I think yes, but for now I kept it
- [ ] Worth a release notes update I think (wait until previous is decided)

Assisted-by: Claude Opus 5 (High)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545932
base-commit: 116e3485d174e7123a2b98392c79c4ff62c4720b
