From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Tue, 04 Nov 2025 04:26:50 +0000
Message-ID: <457782.c3483700856@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3483700856
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just ran into this (with the systemd based initrd). It seems to be related to some degree to ZFS datasets being marked with `mountpoint=legacy` or not. I had to change my datasets to use `mountpoint=legacy` to get it to boot successfully. I used to `boot.zfs.extraPools` for importing my root pool, perhaps that's related...
