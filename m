From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rshim-user-space: 2.6.6 -> 2.7.3
Date: Mon, 01 Jun 2026 09:06:17 +0000
Message-ID: <526668.rc3332927804@nixpkgs.nixlore.dev>
In-Reply-To: <526668.patch.afa86a825f3e@nixpkgs.nixlore.dev>
References: <526668@nixpkgs.nixlore.dev> <526668.patch.afa86a825f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526668#discussion_r3332927804
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
> @@ -42,30 +43,50 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      systemd
>    ];
>  
> +  patches = [
> +    # https://github.com/Mellanox/rshim-user-space/pull/391
> +    # Avoid nested PKG_CHECK_MODULES which leaks help text into ./configure
> +    # as bare shell, producing "fuse_CFLAGS: command not found" noise.
> +    (fetchpatch2 {

Because these URLs are not stable (i.e. their content changes when the PR is updated, or they might even vanish after the PR has been closed) I think it's appropriate to vendor them in-tree with a comment that points to the upstream PRs.
