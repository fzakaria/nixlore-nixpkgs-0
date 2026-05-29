From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 29 May 2026 19:35:06 +0000
Message-ID: <461881.rc3326518813@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3293498957@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3293498957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3326518813
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +let
> +  libnbtplusplus = fetchFromGitHub {
> +    owner = "PolyMC";
> +    repo = "libnbtplusplus";
> +    rev = "2203af7eeb48c45398139b583615134efd8d407f";
> +    hash = "sha256-TvVOjkUobYJD9itQYueELJX3wmecvEdCbJ0FinW2mL4=";
> +  };

Making it an input is also acceptable; some stongly prefer that approach due to the explicit set-pattern.

Personally, I'm fine with using overridable derivation attrs and the `finalAttrs` fixpoint; that is what `overrideAttrs` _is_ for after all.

Both approaches have their own footguns. E.g. due to how `callPackage` handles autoArgs, if you choose a name that ever gets added to top-level `pkgs` set, that will be provided and override your `?` default value.
