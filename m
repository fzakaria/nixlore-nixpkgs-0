From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird: Crashed on Empty Trash of IMAP account
Date: Mon, 24 Aug 2026 15:05:00 +0000
Message-ID: <556085.c5397148983@nixpkgs.nixlore.dev>
In-Reply-To: <556085@nixpkgs.nixlore.dev>
References: <556085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556085#issuecomment-5397148983
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat  Huh.  Sorry.  I am on stable, and Thundebird is from stable (i do grab a couple packages from unstable, including logseq which has also crashed, but not Thunderbird or Firefox).  Stable is currently 26.05.

Or… not?  I have not looked at my channel list, just been running `nixos-rebuild switch --upgrade-all` and figuring i was staying up-to-date.  But this means i am not?  (I am not using home manager, so that being ancient is not a concern.)  So, so sorry for the remedial support you are kindly providing in this bug report:

```shell
root@nixos ~# nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/release-24.05.tar.gz
nixos https://channels.nixos.org/nixos-25.05
nixos-hardware https://github.com/NixOS/nixos-hardware/archive/master.tar.gz
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

```shell
root@nixos ~# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11pre1057499.b47ad65d73ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-25.05, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/store/gmq2gi18nnwmgpragz2kcs397rlk4ymb-nixpkgs/nixpkgs`
```

For whatever it's worth, `nix-store --query --requisites /run/current-system | cut -d- -f2- | sort -u` tells me i have `thunderbird-153.0.3`
