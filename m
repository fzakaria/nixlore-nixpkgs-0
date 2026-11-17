From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Tue, 17 Nov 2026 16:19:01 +0000
Message-ID: <586590.rc4602407676@nixpkgs.nixlore.dev>
In-Reply-To: <586590.patch.bba6fe6d0314@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev> <586590.patch.bba6fe6d0314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#discussion_r4602407676
X-GitHub-Login: reckenrode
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

Adding `locale` to `nativeCheckInputs` should also fix this issue on Darwin. Arguably, it should be done unconditionally, but this issue is affecting staging-next now, and that would cause rebuilds on Linux.
