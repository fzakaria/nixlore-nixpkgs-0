From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: patch skb_zerocopy() to propagate the shared-frag marker
Date: Fri, 23 Oct 2026 16:30:52 +0000
Message-ID: <577937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577937
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel just had [several vulnerabilities accidentally posted to the public mailing list](https://www.phoronix.com/news/LKML-New-Trend-Vulnerabilities). Most of them can be mitigated by blacklisting kernel modules or blocking their autoload, except [ZDI-CAN-33367](https://lore.kernel.org/lkml/BYAPR01MB3830CECF5D0871064C59BA0280662@BYAPR01MB3830.prod.exchangelabs.com/), the network code local privilege escalation. The patches have not yet landed in a kernel release; this PR adds the most critical one.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description. Claude Code used Claude Fable 5.1 and Claude Opus 5.5. I examined all of this work. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode.

This change adds the upstream patch [`net: skbuff: propagate shared-frag marker in skb_zerocopy()`](https://lore.kernel.org/netdev/20261022104217.1852191-1-pointerliu@126.com/) to the Linux kernels of nixpkgs. `skb_zerocopy()` copies the frags of one skb into a different skb, but it does not copy the `SKBFL_SHARED_FRAG` flag. Thus, ESP input does not identify these frags as shared frags, and it writes the decrypted data into the same frags. Through `nfnetlink_queue` or an `openvswitch` upcall, an unprivileged user can write into the page cache of a read-only file that only root can change. The patch is on the netdev list with `Cc: stable`, but no kernel release has it at this time. This change adds the patch to `linux_6_1`, `linux_6_6`, `linux_6_12`, `linux_6_18`, `linux_7_2`, `linux_7_3`, `linux_zen`, `linux_xanmod`, `linux_xanmod_stable` and `linux_xanmod_latest`. For `linux_7_3`, `fetchpatch` gets the upstream patch. The other kernels do not have the `from->unreadable` check after the loop that copies the frags. Thus, they get `skb-zerocopy-shared-frag-pre-7.3.patch`, which has the same change, but the lines around it are different. `linux_7_3` builds correctly on x86_64-linux.

### Test

`linux_7_3` builds correctly on x86_64-linux, and the patch applies without fuzz. I also applied the pre-7.3 patch with `patch -p1 --dry-run` to `net/core/skbuff.c` of each of the other kernels. The patch applies without fuzz to each kernel:

- `linux_6_1` (6.1.190): offset -507 lines
- `linux_6_6` (6.6.160): offset -234 lines
- `linux_6_12` (6.12.114): offset -12 lines
- `linux_6_18` (6.18.58): no offset
- `linux_7_2` (7.2.12): offset 51 lines
- `linux_zen` (7.2.11-zen1): offset 51 lines
- `linux_xanmod` (6.18.58-xanmod1): no offset
- `linux_xanmod_stable` and `linux_xanmod_latest` (7.2.12-xanmod1): offset 51 lines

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577937
base-commit: 7b4ba77507d2745a9060e33bce7db69439ed9e3f
