From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Thu, 13 Aug 2026 11:15:27 +0000
Message-ID: <508608.rc3774834873@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3653424976@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3653424976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3774834873
X-GitHub-Login: r-vdp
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

Yeah, but that would also introduce some inconsistency where we have the `passwordFilesLocation` option that affects things like `passwd` and `shadow` but not `sub{u,g}id`, which need to be manually dealt with.
So I think it's nicer to have consistent behaviour for all of these (or be very explicit about the difference in behaviour, but I think that that's not very elegant).
