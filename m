From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 11:12:41 +0000
Message-ID: <432251.c3216716565@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216716565
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try:
> 
> nixpkgs.overlays = [ (final: prev: {
>   gdm = prev.gdm.overrideAttrs (old: {
>     mesonFlags = old.mesonFlags or [] ++ [
>       (lib.mesonOption "run-dir" "/run/gdm")
>     ];
>   })
> })];
> 
> ?
> 
> Edit: fixed path to be `/run/gdm`, not `/run`

You are missing a colon for `gdm = ...;`, but other than that, the patch works, also I checked the `mv /var/run /var/run.bak && reboot` and gdm does not try to create a directory there.

And I think I have a suspicion why the /var/run directory was created by gdm. Initially, I had wrong root directory permissions (#432261) and systemd-tmpfiles did not create the symlinks, I assume also the /var/run symlink was missing, so gdm created the directory.
