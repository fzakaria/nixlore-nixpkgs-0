From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 02 Feb 2026 21:17:49 +0000
Message-ID: <444217.rc2756150210@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2756150210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +
> +    patches = [
> +      # Use libraries from nixpkgs instead of trying to download them
> +      (replaceVars ./dependencies.patch {
> +        fftwLib = fftwFloatStatic.out;
> +        fftwDev = fftwFloatStatic.dev;
> +        flint = flintStatic.out;
> +      })

You know it would be nice to make sure the patches apply altogether, and it will be more natural if you'd take the next advice I'm going to suggest.
