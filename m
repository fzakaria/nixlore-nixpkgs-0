From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Tue, 09 Dec 2025 14:28:24 +0000
Message-ID: <468273.rc2602910443@nixpkgs.nixlore.dev>
In-Reply-To: <468273.rc2595632062@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev> <468273.rc2595632062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#discussion_r2602910443
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -40,6 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isCygwin ''
> +    substituteInPlace \
> +      blake3_impl.h \
> +      blake3_dispatch.c \
> +      --replace-fail 'defined(_WIN32)' '(defined(_WIN32) || defined(__CYGWIN__))'
> +  '';

Looks like someone beat me to it.  I updated the PR to fetchpatch it.  Is it a bad idea to fetch a PR patch?
