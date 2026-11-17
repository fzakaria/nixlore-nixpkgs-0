From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Tue, 17 Nov 2026 17:29:42 +0000
Message-ID: <586590.rc4603319812@nixpkgs.nixlore.dev>
In-Reply-To: <586590.rc4602407676@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev> <586590.rc4602407676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#discussion_r4603319812
X-GitHub-Login: vcunat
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

Ooh, I forgot this PR with a lot happening.
