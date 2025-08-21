From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poor interaction between nixos/lib/make-ext4-fs.nix and sdImage.expandOnBoot leads to failure on first boot
Date: Thu, 21 Aug 2025 05:57:48 +0000
Message-ID: <435489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435489
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depending on the files included in the rootfs (adding a lot of small files via `installer/cd-dvd/channel.nix` for example), `make-ext4-fs.nix` can wind up creating a disk image that only has 68 inodes free

`setup-etc.pl` then fails to create critical things like `/etc/systemd`
and AFTER that failed, `sdImage.expandOnBoot` then expands things, and now it has plenty of free space

then systemd explodes due to no `default.target` and the machine hangs

`nix build github:cleverca22/rpi-nixos-example/broken#packages.aarch64-linux.sdImage` should reproduce a broken image with only 68 inodes free

moving the rootfs expand earlier (either initrd, or an activate script) would be one solution to the problem
changing `make-ext4-fs.nix` to leave more free space is another

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435489
