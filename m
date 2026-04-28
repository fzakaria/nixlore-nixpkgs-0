From: "dsaard" <dsaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/parallels-guest: fix prltoolsd on NixOS for Parallels 26+
Date: Tue, 28 Apr 2026 21:26:42 +0000
Message-ID: <513034.c4339183596@nixpkgs.nixlore.dev>
In-Reply-To: <513034@nixpkgs.nixlore.dev>
References: <513034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513034#issuecomment-4339183596
X-GitHub-Login: dsaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking the `prlfsmountd` binary on my NixOS VM, both paths are hardcoded in it:

```
/media/psf
/media/psf/Home
/media/psf/Host
/mnt/psf
/mnt/psf/Home
```

The actual path selection happens in the shell script wrapper (`prlfsmountd.sh`, line 62):

```sh
[ -d "/media" ] && MNT_PT=/media/psf || MNT_PT=/mnt/psf
```

So the logic is purely: if `/media` exists → use `/media/psf`, otherwise → use `/mnt/psf`. On NixOS, `/media` doesn't exist by default, so it falls through to `/mnt/psf`. On Ubuntu/Debian `/media` is always present, which explains why you see `/media/psf`.

The same script also contains:
```sh
[ -f /etc/fstab ] && touch -c /etc/fstab
```
which causes the harmless warning on NixOS since `/etc/fstab` is a read-only Nix store symlink.

Given this, the fix in the NixOS module (creating `/mnt/psf` via `systemd.tmpfiles`) seems like the right layer — the script itself handles the path selection correctly once the directory exists.
