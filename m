From: "xqtc161" <xqtc161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/networkd: reload when netdev configuration changes
Date: Mon, 30 Nov 2026 19:15:04 +0000
Message-ID: <595739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595739
X-GitHub-Login: xqtc161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd v257 introduced graceful reloads of existing netdevs. See here: https://github.com/systemd/systemd/releases/tag/v257.

relevant systemd release notes
```
* systemd-networkd now gracefully updates netdev settings specified in
  .netdev files when 'networkctl reload' is called. Previously, if the
  relevant interfaces existed, new settings would not be applied. Now,
  new settings will be applied if possible. Some settings cannot be
  updated after a netdev is configured, e.g. VLAN ID can be only
  specified on creation. To change such settings, user needs to remove
  existing interfaces, and invoke 'networkctl reload' or restart
  systemd-networkd.
```
So this PR changes existing behavior so that on a netdev change a reload is triggered during a config switch rather than a restart.

I also added a test that tracks networkd's InvocationID across a reload to make sure no restart happens. The test's reload changes a bridge device's priority which is also verified in the test.

Is this still eligible for a backport to 26.11? If it isn't I can also add a short description of these changes to the 27.05 release notes.

This is my first NixOS module contribution so feedback and criticism are welcome :)

Closes #574094

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
I did not use any AI tools.
- Tested, as applicable:
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595739
base-commit: 4a50d403d951e5b04b94aa04743cd86ac87e6082
