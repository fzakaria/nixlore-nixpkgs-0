From: "gfriloux" <gfriloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-single-disk-zfs-image.nix: Unable to build image - Kernel module 9p missing
Date: Tue, 28 Oct 2025 16:04:49 +0000
Message-ID: <455144.c3457271248@nixpkgs.nixlore.dev>
In-Reply-To: <455144@nixpkgs.nixlore.dev>
References: <455144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455144#issuecomment-3457271248
X-GitHub-Login: gfriloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

To help with testing, i just published a test repository : https://github.com/gfriloux/nix-vm

Using `qcow.nix` (that relies on `make-single-disk-zfs-image.nix`) will fail with the error mentioned on first comment.
Using `qcow.ext4.nix` (that relies on `make-disk-image.nix`) will work.

To build:
```
nix build .#nixosConfigurations.build-qcow2-ext4.config.system.build.qcow2
nix build .#nixosConfigurations.build-qcow2-zfs.config.system.build.qcow2
```
