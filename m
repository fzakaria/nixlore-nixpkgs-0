From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 26 Nov 2026 14:05:15 +0000
Message-ID: <590151.rc4709461843@nixpkgs.nixlore.dev>
In-Reply-To: <590151.rc4708842280@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.rc4708842280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4709461843
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -359,13 +359,24 @@ in
> [...]
> +          (with this option disabled), you should boot
>            with the `zfs_force=1` option as a kernel parameter (e.g. by manually
> -          editing the kernel params via your bootloader).
> -          You should only need to do this after unclean shutdowns.
> +          editing the kernel params via your bootloader) to disable
> +          the protection just for that boot. Upon success, the pool will record this
> +          machine's `hostid` (see {option}`networking.hostId`),
> +          so subsequent boots work without `zfs_force=1` again.

@SuperSandro2000 Which ones, can you link?

Also sounds a bit dubious to me whether such a disabling would really be effective vs people with physical access to a computer.
