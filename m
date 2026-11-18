From: "jvasile" <jvasile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request Hydra coverage for Raspberry Pi kernels (linux_rpi) on aarch64
Date: Wed, 18 Nov 2026 12:33:22 +0000
Message-ID: <589910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589910
X-GitHub-Login: jvasile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Raspberry Pi Foundation maintains its own fork of Linux. It sits downstream of mainline kernel.org: Pi-specific drivers and firmware interfaces land there first, and some never go upstream.  NixOS by default ships the mainline kernel. The nixos-hardware Pi profile switches you to the Foundation fork, packaged in nixpkgs as linux_rpi*. That fork is the downstream kernel.

NixOS users on Raspberry Pi who opt for the `nixos-hardware` and `raspberry-pi-*` profiles (which is the documented path for
hardware support) must compile `linux_rpi` from source.  On an older pi, this can take a day to compile.  Moving the job to an `x86_64` builder, this runs under `qemu-aarch64` emulation and takes many hours (> 12 on my recent-ish machine). No substitute exists on `cache.nixos.org`.

Verified on `nixos-26.05` (`f68407657ad294471eb4b2e65d193df26edf729f`):

```
$ nix path-info --store https://cache.nixos.org /nix/store/h3skp712sjlyfapi773wg0x17763cwj-linux-rpi-6.18.60-stable_20261103
error: getting status of "/nix/store/h3skp712sjlyfapi773wg0x17763cwj-linux-rpi-6.18.60-stable_20261103": No such file or directory
```

The generic `aarch64` kernel has no `bcm2835-mailbox` driver, so no`/dev/vcio`. That breaks `vcgencmd`, which underpins voltage detection and undervoltage warnings. The downstream kernel is the only fix.  While the generic kernel is cached, the Pi-specific kernel is not, so downstream-kernel users face a real barrier to running nixos.  If they want support for things like voltage detection, they face a nix build step that is prohibitively long-running.

The solution, I think, is to include the downstream Raspberry Pi kernels for `aarch64` in the release jobset (`nixos/release.nix`, near the `sd_image` jobs), or a downstream-kernel SD image variant, so Hydra builds them and the stable cache serves them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/589910
