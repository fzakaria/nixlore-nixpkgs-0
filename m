From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/qemu-vm: pass /dev/fd arguments through to QEMU
Date: Mon, 16 Nov 2026 04:11:26 +0000
Message-ID: <588883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588883
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SMBIOS credentials (`virtualisation.credentials` with the default
`smbios` mechanism on x86) are passed to QEMU as a Bash process
substitution:

    -smbios type=11,path=<(echo 'io.systemd.credential.binary:…'; base64 -w0 …)

Since 0d3c836 (#578536) the start script launches QEMU through
`run-virtiofsd-qemu`, whose `asyncio.create_subprocess_exec()` closes all
inherited file descriptors by default, so QEMU fails immediately:

    qemu-system-x86_64: -smbios type=11,path=/dev/fd/63: Could not open '/dev/fd/63': No such file or directory

This keeps the file descriptors referenced as `/dev/fd/N` in QEMU's
arguments open via `pass_fds`, skipping any that are not actually open.
All other descriptors are still closed, as before.

Fixes `nixosTests.systemd-initrd-credentials`, `nixosTests.spire` and
`nixosTests.systemd-journal-upload` (e.g. https://hydra.nixos.org/build/353088749).

ZHF: #584347

cc @Ma27 (author of #578536)

Could someone with triage rights add the `0.kind: ZHF Fixes` label?

AI disclosure: the root-cause investigation, the fix and this description
were produced with Claude Code (Claude Opus 5.5) and reviewed by me.
Verified locally on x86_64-linux: `systemd-initrd-credentials`, `spire`
and `systemd-journal-upload` fail on master with the error above and pass
with this change; `nixosTests.login` (no credentials) still passes, and the
runner's `ty`/`ruff` checks pass.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588883
base-commit: e414f2d0be901116e0cd78fbea8b92451991f552
