From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lustrate: init module, for systemd initrd
Date: Sun, 12 Apr 2026 04:51:32 +0000
Message-ID: <509036.c4230779822@nixpkgs.nixlore.dev>
In-Reply-To: <509036@nixpkgs.nixlore.dev>
References: <509036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509036#issuecomment-4230779822
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate, I agree with the assessment that this module is likely better kept out of tree. I slept on it and kept coming up with possible unexpected interactions with systemd-repart, systemd-volatile-root (we don't have that in NixOS yet, i know), `/etc` overlay, ephemeral root setups...

On the other hand, on setups where lustration worked, where you know what you do is move some directories after mounting `/sysroot` and before mounting anything else, I don't see it *breaking* any more than it would have either.

So, I think this modules pecifically could be treated as a similar situation as stuff like "fresh zfs dataset every boot" setups. For example, nixos-{bits,infect} etc can integrate it themselves as a part of their installation process, retaining how it worked (or not) after migration away from scripted initrd.

I do agree that the niche of "replacing existing installation on existing storage without repartitioning" needs better support. I had [some ideas](https://gist.github.com/dramforever/bf339cb721d25892034e052765f931c6) about booting from `X-subdir` mounts, but installation in this setup was ... left as an exercise.
