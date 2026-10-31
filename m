From: "Whissi" <Whissi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vmware-guest: use fuse3 for vmblock mount
Date: Sat, 31 Oct 2026 04:27:59 +0000
Message-ID: <581265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581265
X-GitHub-Login: Whissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a few days, after a system update, I noticed that the `/run/vmblock-fuse` mount failed:

```
Oct 29 03:36:50 vm-nixos systemd[1]: Mounting VMware vmblock fuse mount...
Oct 29 03:36:50 vm-nixos mount[6852]: mount: /run/vmblock-fuse: wrong fs type, bad option, bad superblock on /nix/store/xaly9grqaw4bdpz4a1jrks9pl3pi9v62-open-vm-tools-13.1.0/bin/vmware-vmblock-fuse, missing codepage or helper program, or other error.
Oct 29 03:36:50 vm-nixos mount[6852]:        dmesg(1) may have more information after failed mount system call.
Oct 29 03:36:50 vm-nixos systemd[1]: run-vmblock\x2dfuse.mount: Mount process exited, code=exited, status=32/n/a
Oct 29 03:36:50 vm-nixos systemd[1]: run-vmblock\x2dfuse.mount: Failed with result 'exit-code'.
Oct 29 03:36:50 vm-nixos systemd[1]: Failed to mount VMware vmblock fuse mount.
```

After looking into this I noticed that NixOS removed FUSE 2 which removed `mount.fuse` helper.

Luckily, VMware vmblock fuse mount already supports FUSE 3 so we just need to change the type so that we will use `mount.fuse3` helper instead.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581265
base-commit: 5cf1ba568dd5c875ad16fc959e5df930085be1d1
