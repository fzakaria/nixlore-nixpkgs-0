From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 00:45:42 +0000
Message-ID: <590151.rc4622876067@nixpkgs.nixlore.dev>
In-Reply-To: <590151.rc4622564155@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.rc4622564155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4622876067
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -359,13 +359,39 @@ in
> [...]
> +
> +          Thus it is recommended to keep this option disabled, keeping the protection.
> +
> +          However, on machines where the mentioned situations are unlikely,
> +          you may enable this option to avoid failing boots after having used
> +          the pool on another machine and forgotten `zpool export`, such as
> +          on headless servers whose boot you may sometimes need to fix by
> +          mounting their root filesystems on another server.

@ThinkChaos I am definitely not in favour of removing this option, because while learning more about this, I concluded that I actually want to have this option on at all times on my servers.

The situation ZFS protect against here is extremely unlikely, especially on servers, and the situation that will be broken by it is very likley (every time some NixOS upgrade messes up and breaks booting, I have to shut down the AWS machine, attach the disk volume to another running disk, mount it, fix its contents, and reattach to the original machine), so I figured there will actually be a group of users for which this option being `true` is the most sensible setup.
