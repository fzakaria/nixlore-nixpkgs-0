From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sat, 01 Aug 2026 22:50:24 +0000
Message-ID: <508608.rc3696844755@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3653424976@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3653424976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3696844755
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -87,6 +114,24 @@ in
> [...]
> +
> +        The subid files are an exception: `newuidmap` rejects symlinks, so they
> +        are bind-mounted into `/etc` (or generated at build time when `/etc` is
> +        immutable) instead of being symlinked.
> +      '';
> +    };
> +
> +    importLegacyState = lib.mkOption {

I would encourage users of preservation then to change these mounts to /etc/passwd etc. direclty, then this would be solved.

However, since this is now done all in one binary, I'm fine with how it is.
