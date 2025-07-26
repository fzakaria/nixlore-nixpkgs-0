From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmisson: use umask from settings
Date: Sat, 26 Jul 2025 03:20:52 +0000
Message-ID: <428268.c3121101039@nixpkgs.nixlore.dev>
In-Reply-To: <428268@nixpkgs.nixlore.dev>
References: <428268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428268#issuecomment-3121101039
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jackrosenberg, thanks for trying to improve the status of transmission in `nixos-containers`.
Here what I can say about this so far (without having taken time to test transmission in a container yet):
- `Umask = cfg.settings.umask` would be incorrect when `cfg.package == pkgs.transmission_3` because `18` would not be understood correctly by systemd. So this direct approach seems doomed.
- What directories or files does systemd create that make you want to change their permissions by changing systemd's `Umask=`? Because AFAIK its only use is for ancestor directories to `BindPaths=` and the like, and I don't see why you need to change them from `711` (ie. `Umask=066`) because transmission is not supposed to write to them. But maybe you have problems because you disabled `RootDirectory=` to begin with and thus systemd creates those directories globally instead of within its own chroot.
- There should be no need to use `mkForce` on `StateDirectoryMode` which uses `mkDefault`.
- I have to investigate to know better, but I'm quite surprised we cannot somehow make `RootDirectory=` work inside a `nixos-container`, is the error still related to `/run/transmission/run/host/.os-release-stage/`?
