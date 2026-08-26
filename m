From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu_test: drop force-uid0-on-9p.patch once #552774 lands?
Date: Wed, 26 Aug 2026 13:34:20 +0000
Message-ID: <556735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556735
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the [discussion from 552774](https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5423797113).

We have a [patch](https://github.com/NixOS/nixpkgs/blob/5f75813554c92857d36270da8e132bd8abef4ca0/pkgs/by-name/qe/qemu/force-uid0-on-9p.patch) for QEMU that gets applied only when [nixosTestRunner = true](https://github.com/NixOS/nixpkgs/blob/21afb5bff18125a272b395974ce0a2a0aa563321/pkgs/by-name/qe/qemu/package.nix#L288) (i.e. for [qemu_test](https://github.com/NixOS/nixpkgs/blob/6ef2e87cd77722b774db356b536e716f6e6f551d/pkgs/top-level/all-packages.nix#L7896-L7900)). The patch forces `st_uid/st_gid` to 0 when when using 9p in qemu_test [1].

#552774 switches to virtiofs and passes `--translate-uid/translate-gid` to achieve the same result as the 9p QEMU patch. Since the 9p patch is only used for qemu_test, I personally see no reason to keep it around after #522774, unless people want to keep using 9p for vm tests specifically. In a regular `build-vm` or regular qemu usage it isn't present already. I stumbled upon this when I spun up a microvm.nix using 9p and microvm.nix uses the [nixosTestRunner by default](https://github.com/microvm-nix/microvm.nix/blob/ad098ef4658203b3bbc39523ca3f72ece1553e24/lib/runners/qemu.nix#L23), which made parts of the FS have uid/gid 0.

[1]: The patch also tries to be smart around the nix store, but I think this part never(?) worked in the first place.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556735
