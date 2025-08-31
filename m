From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 21:05:58 +0000
Message-ID: <438728.rc2312627784@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312184127@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312184127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312627784
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,60 +1,96 @@
> [...]
> +  ...
> +}@args:
> +if args ? extraPackages then
> +  lib.warn
> +    "Overriding television with the 'extraPackages' attribute is deprecated. Please use `television.withPkgs (p: [ p.fd ...])` instead."
> +    television.withPkgs
> +    (_: args.extraPackages)
> +else

I'll just make it a constant assertion because migration is pretty straight-forward.
