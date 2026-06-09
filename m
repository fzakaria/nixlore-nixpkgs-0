From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/etc-overlay: ship empty /etc/machine-id placeholder on immutable /etc
Date: Tue, 09 Jun 2026 13:55:04 +0000
Message-ID: <529950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529950
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#523894 made `/etc/machine-id` a symlink to `/var/lib/nixos/machine-id` and
created the target with content `uninitialized`.
Unfortunately the generated id is never committed, because:

* `systemd-machine-id-commit.service` has `ConditionPathIsReadWrite=/etc`,
  which is always false on the read-only overlay, so the unit is skipped.
* Even with that condition cleared, `machine_id_commit()` checks whether
  `/etc/machine-id` itself is a mountpoint (no symlink following), finds the
  symlink isn't, and exits without writing.

So `/var/lib/nixos/machine-id` stays `uninitialized` forever, every boot is
`ConditionFirstBoot=yes`, and the machine-id is random on every boot.

I think it's more correct to have an empty regular file in the etc image so that:

* systemd bind-mounts `/run/machine-id` over it for the session.
* `ConditionFirstBoot` is `no`, which is the only logical default for a file
  that can never change. The previous behaviour fired first-boot units on every boot.
* `systemd-machine-id-commit` is cleanly condition-skipped, no failed unit.
* Users who want persistence can bind a writable backing file onto the file
  and have commit write through it, which does not work with a symlink.

The whole attrset is `mkDefault`, so any user definition of
`environment.etc.machine-id` overrides it.

For users who need a persistent ID, there are two main options:
* bind-mount a writable backing file from initrd (and clear the commit condition)
* pass `systemd.machine_id=` / `systemd.machine_id=firmware` on the kernel command line.

cc @anglesideangle @rebmit @nikstur

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529950
base-commit: 410a3a0797f45e9306d8b7b6c4491ab09973afbe
