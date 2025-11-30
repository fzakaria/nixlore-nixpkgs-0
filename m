From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Sun, 30 Nov 2025 13:49:45 +0000
Message-ID: <457782.c3592566032@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3592566032
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, see legacy mountpoints cannot be mounted using `-o zfsutil`, see https://github.com/openzfs/zfs/blob/7f7d4934cbc37ef96f5007a21c3b7d7a8f69193d/cmd/mount_zfs.c#L309-L330.

The old behaviour is equivalent to `mount -i` however I don't think there's a way to specify options on `mount` itself (I guess because it depends on which stage 1 impl you're using)
