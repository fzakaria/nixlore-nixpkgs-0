From: "axunes" <axunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Thu, 19 Mar 2026 15:57:40 +0000
Message-ID: <501176.c4091233277@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4091233277
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to nixpkgs. Thanks for the contribution!
> 
> > I was under the impression that quake106.zip would be cached by Hydra but now I'm not so sure.
> 
> Hydra won't cache any package with the 'unfree' license. [Wiki entry](https://wiki.nixos.org/wiki/Unfree_software)
> 
> The code looks good to me, but I haven't tested yet with the various source ports in nixpkgs. Do you plan on introducing this as an input in `ironwail`, `quakespasm`, etc.? Glancing at the code it shouldn't be too cumbersome to include. Maybe with a `withShareware ? true` boolean.

I've tried with quakespasm, vkquake, and fteqw. Out of those, only fteqw automatically finds the id1 direcory in share/games/quake. It would be neat to have the source ports bring in pak0.pak by default because if my understanding is correct pak0.pak is the same in both the shareware and registered versions of 1.06, so to play the other episodes the user only needs to provide pak1.pak which is pretty cool. Maybe we could have it be an optional requireFile? I haven't looked at what's going on in the source port packages, and I also don't know that much about quake modding so I can't say if excluding the id1 folder is ever mandatory for a mod and if ports take care of that or if we would need to account for that.
```
[axunes@midnight:~]$ nix eval --raw nixpkgs#b43Firmware_6_30_163_46.src/nix/store/pngz4vhqy1nnkzk2vnpyxf09bchv4z36-broadcom-wl-6.30.163.46.tar.bz2
[axunes@midnight:~]$ nix path-info --store https://cache.nixos.org /nix/store/pngz4vhqy1nnkzk2vnpyxf09bchv4z36-broadcom-wl-6.30.163.46.tar.bz2
/nix/store/pngz4vhqy1nnkzk2vnpyxf09bchv4z36-broadcom-wl-6.30.163.46.tar.bz2

[axunes@midnight:~]$ NIXPKGS_ALLOW_UNFREE=1 nix eval --raw nixpkgs#b43Firmware_6_30_163_46 --impure/nix/store/cp9fcjz0alm39rvsp2534bs8w0d36g1g-b43-firmware-6.30.163.46
[axunes@midnight:~]$ nix path-info --store https://cache.nixos.org /nix/store/cp9fcjz0alm39rvsp2534bs8w0d36g1g-b43-firmware-6.30.163.46
don't know how to build these paths:
  /nix/store/cp9fcjz0alm39rvsp2534bs8w0d36g1g-b43-firmware-6.30.163.46
error: path '/nix/store/cp9fcjz0alm39rvsp2534bs8w0d36g1g-b43-firmware-6.30.163.46' is not valid
```
this is what I didn't understand about the unfree stuff, why does the src get cached? This is desirable for this package but seeing as I don't know why the caching happens I guess we'll just have to wait and see if it happens for this package too.

Also forgot to mention that the games directory doesn't get linked to /run/current-system/sw/share/ if something like your desktop environment doesn't already link all of /share (I experienced this on Sway).
