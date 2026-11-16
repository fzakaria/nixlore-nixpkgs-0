From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] VM tests for Archlinux
Date: Mon, 16 Nov 2026 22:13:36 +0000
Message-ID: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a long time, only NixOS benefited from the marvel that the test framework represent to all of us.

I recently got into a quick hobby called Lix and we have to maintain now installers for non-NixOS distributions, including non-Linux OSes.

Enter into [Allison Karlitskaya](https://codeberg.org/lis)'s [VM runner](https://cfp.all-systems-go.io/all-systems-go-2025/talk/MLTTHW/).

It boots a stock "cloud" image and drives it entirely from the outside
using:

- systemd credentials over SMBIOS type 11 OEM strings (good)
- boot completion arrives as a sd_notify message over AF_VSOCK (very good)
- commands are run over SSH through a AF_VSOCK listener (incredible)

No need for any cloud-init, nor a guest agent, nor network. Just vanilla systemd.

Once you have this, we wrap it in a familiar API for test scripts to the NixOS test framework (but async!) and wrap it into familiar Nix code. And here you go, feeling at home like with NixOS modulo provisioning.

This was successfully tested on ~15 VM tests on Arch Linux for the Lix installer and helped me find a couple of bugs!

*Limitations*:

- x86_64-only, requires a patch upstream (but easy to fix)
- Linux only, I have an upcoming PR based on @booxter's work to extend it to Darwin via Tart :-).
- Debian 13 won't work because they do not generate SSH host keys if you don't use cloud-init somehow (sad)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/589203
base-commit: b12f160c70c1b744a4c75eb7dcf96a1fcf47239c
