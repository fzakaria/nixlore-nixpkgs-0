From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned: update
Date: Wed, 05 Nov 2025 12:18:24 +0000
Message-ID: <458791.rc2494225195@nixpkgs.nixlore.dev>
In-Reply-To: <458791.rc2494215737@nixpkgs.nixlore.dev>
References: <458791@nixpkgs.nixlore.dev> <458791.rc2494215737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458791#discussion_r2494225195
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/tests/manpage-urls.nix b/doc/tests/manpage-urls.nix
> @@ -2,12 +2,12 @@
> [...]
> -  invalidateFetcherByDrvHash,
> +  testers,
>    cacert,
>    python3,
>  }:
>  
> -invalidateFetcherByDrvHash (
> +testers.invalidateFetcherByDrvHash (

Nope, it will fail building the manual otherwise. That's because the manual is built with the pinned nixpkgs, and the new pin now has the top-level attribute throwing. Gave me a CI failure before.
