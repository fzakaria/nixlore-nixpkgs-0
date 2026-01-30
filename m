From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Fri, 30 Jan 2026 22:52:55 +0000
Message-ID: <484501.c3826207239@nixpkgs.nixlore.dev>
In-Reply-To: <484501@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#issuecomment-3826207239
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaik mpv from current nixpkgs does not read `/etc/mpv` for its config:
```
$ nix-shell -I nixpkgs=channel:nixos-unstable -p mpv --run 'strace --trace=%file mpv 2>&1 | grep mpv.conf'
newfstatat(AT_FDCWD, "/home/yuki/.config/mpv/mpv.conf", 0x7ffd7109cf20, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/yuki/.config/mpv/config", 0x7ffd7109cf20, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/yuki/.mpv/mpv.conf", 0x7ffd7109cf20, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/yuki/.mpv/config", 0x7ffd7109cf20, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/iwkh6275i0ppf09arh13jbk31m0rly9x-mpv-0.41.0/etc/mpv/mpv.conf", 0x7ffd7109cf20, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/iwkh6275i0ppf09arh13jbk31m0rly9x-mpv-0.41.0/etc/mpv/config", 0x7ffd7109cf20, 0) = -1 ENOENT (No such file or directory)
```

i had to add a patch in my dotfiles for similar idea to work
```
mpv-unwrapped = pkgs.mpv-unwrapped.overrideAttrs (final: prev: {
  mesonFlags = prev.mesonFlags ++ [(lib.mesonOption "sysconfdir" "/etc")];
});
```

see https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-3065881828 for why the flag was not set historically

this flag can be set now since https://github.com/mpv-player/mpv/pull/16527 is contained in 0.41.0, which is already packaged by nixpkgs

if you make mpv look into `/etc` for its config, this pull request should close https://github.com/NixOS/nixpkgs/issues/329258 and https://github.com/NixOS/nixpkgs/issues/397333 as completed
