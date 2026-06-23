From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 23 Jun 2026 18:19:34 +0000
Message-ID: <531455.c4782185035@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#issuecomment-4782185035
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue because of the `ln` container error, I ran into this as well, with a customized `extra-sandbox-paths` of:
`/bin/sh=/nix/store/y23nm3xd4m2xz925l5j9b1dhqaf7zfhr-busybox-1.37.0/bin/busybox /dev/net /nix/store/j80j6bhvnk63ziv4awgz446fhhw3kmm4-qemu-aarch64-binfmt-P /run/binfmt /var/cache/ccache`
```nix
{ config, ... }: {
  programs.ccache.enable = true;
  nix.settings.extra-sandbox-paths = [
    "/dev/net"
    config.programs.ccache.cacheDir
  ];
}
```
After removing ccache's directory (which breaks `programs.ccache.packageNames`), container tests pass.
