From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Error: Command "--ozone-platform=wayland" not found
Date: Wed, 11 Feb 2026 17:16:33 +0000
Message-ID: <489339.c3885813289@nixpkgs.nixlore.dev>
In-Reply-To: <489339@nixpkgs.nixlore.dev>
References: <489339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489339#issuecomment-3885813289
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any overlays. But your response made me figure out the problem: if the $NIXOS_OZONE_WL variable is set, it causes the wrapper to add additional arguments and fail with the error I described above:

```fish
# fish shell
❯ obsidian version
2026-02-11 17:11:34 Loading updated app package /home/lukas/.config/obsidian/obsidian-1.12.1.asar
Error: Command "--ozone-platform=wayland" not found. It may require a plugin to be enabled.
# unsets the variable in fish shell
❯ set -e NIXOS_OZONE_WL
❯ obsidian version
2026-02-11 17:11:38 Loading updated app package /home/lukas/.config/obsidian/obsidian-1.12.1.asar
1.12.1 (installer 1.11.5)
❯ cat (readlink (which obsidian))
#! /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash -e
exec "/nix/store/2z49xd7b993h6qx71y335zr0s3l5klrp-electron-38.8.0/bin/electron"  /nix/store/dyw7nabbkka9nqy4n8chhkhsrrvdgqr9-obsidian-1.11.5/share/obsidian/app.asar ${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}  "$@" 
```

```bash
# bash shell
❯ obsidian version
2026-02-11 17:14:33 Loading updated app package /home/lukas/.config/obsidian/obsidian-1.12.1.asar
Error: Command "--ozone-platform=wayland" not found. It may require a plugin to be enabled.
❯ unset NIXOS_OZONE_WL
❯ obsidian version
2026-02-11 17:14:42 Loading updated app package /home/lukas/.config/obsidian/obsidian-1.12.1.asar
1.12.1 (installer 1.11.5)
