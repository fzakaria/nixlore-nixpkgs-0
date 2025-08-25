From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dedup bcachefs filesystems before unlocking
Date: Mon, 25 Aug 2025 20:36:07 +0000
Message-ID: <429126.c3221664412@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126#issuecomment-3221664412
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A user can specify their fs by /dev/disk/by-uuid/* and this will work just fine. It will also work for all the users of disko, because it does exactly that.

So does `nixos-generate-config`. That isn't the point.

> This allows for only one password, which won't be compatible with a user having multiple bcachefs filesystems with different passphrases.

The way systemd-cryptsetup handles this is by falling back to a prompt if the cached password doesn't work.

I think there's a lot of benefit to aligning with how upstream does this for LUKS devices, so I still think we should do that.
