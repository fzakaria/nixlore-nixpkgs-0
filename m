From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: ensure build info pointing to dev outputs is removed
Date: Thu, 23 Apr 2026 16:58:40 +0000
Message-ID: <512074.rc3132412520@nixpkgs.nixlore.dev>
In-Reply-To: <512074.rc3132195025@nixpkgs.nixlore.dev>
References: <512074@nixpkgs.nixlore.dev> <512074.rc3132195025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512074#discussion_r3132412520
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
> @@ -91,7 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postFixup = lib.optionalString (lib.elem "dev" finalAttrs.outputs) ''
>      # The build info (parameters to ./configure) are hardcoded
> -    # into the library. This clears all references to $dev/include.
> +    # into the library. This clears all references to $dev/include
> +    # and the dev inputs recorded from build depencies and gcc.

I clean that up once we have decided which solution to use.
