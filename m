From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Thu, 28 May 2026 07:10:14 +0000
Message-ID: <525118.c4561593961@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4561593961
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you simply put a filesystem on /dev/mapper/cryptkey and create the keyfile on this fs (e.g. as /key) this will satisfy your usecase.

@nikstur which file system are you referring to?

I have a setup where I have some random data on a partition (called cryptkey) which is unlocked with a password. The contents of `/dev/mapper/cryptkey` are the keyfile which unlock my encrypted root (`cryptroot`) and encrypted swap (`cryptswap`). I've had this setup ever since I started using NixOS over 6 years ago.

I was quite surprised when this suddenly broke. Granted the old shell script boot worked with this just fine, and even when the default switched to systemd boot it also worked fine (albeit having systemd manage doing the unlock).

As of right now, I can no longer boot any of my machines with this setup. Sure I suppose leaning on password reuse is something I can try instead of using a key-file, but I just wanted to ask, is it intentional to break what has been a valid luks setup (as far as NixOS has supported it for years until now)?

If yes, is this documented anywhere with any suggested alternative? I don't mind rolling some systemd glue code but I'm not exactly sure what's the path forward. Hence the revert just to get things back in working order. Happy if this goes away in the long term as long as there's some suggested path on how to make keyfiles work!

EDIT: rereading I think I see what you mean, though this will require some surgery which may end up locking me out of my disks. Probably worth documenting this loudly for anyone else who gets bitten by this if the breakage is intentional
