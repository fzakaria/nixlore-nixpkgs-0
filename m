From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Wed, 18 Nov 2026 19:37:53 +0000
Message-ID: <586590.rc4619727721@nixpkgs.nixlore.dev>
In-Reply-To: <586590.rc4602407676@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev> <586590.rc4602407676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#discussion_r4619727721
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
> @@ -38,7 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> -  patches = [ ];
> +  patches = [
> +    # The test crashes with FileNotFoundError when locale(1) is not in PATH,
> +    # e.g. in the Darwin sandbox. Not yet fixed upstream.
> +    ./output-control-chars-no-locale.patch
> +  ];

Done, replaced the patch with unixtools.locale. pkgsStatic needed it too, so it's added for Darwin and cross builds to avoid Linux rebuilds
