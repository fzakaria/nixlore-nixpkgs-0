From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 03:20:17 +0000
Message-ID: <590151.rc4623917437@nixpkgs.nixlore.dev>
In-Reply-To: <590151.rc4622564155@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.rc4622564155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4623917437
X-GitHub-Login: amarshall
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

We should not give a recommendation contrary to upstream, as the default is *not* `-f` upstream, and afaik neither upstream’s docs nor any other distro’s docs recommend it as the default. If it should be recommended in some cases, IMO that should go in upstream’s docs or *perhaps* the wiki.
