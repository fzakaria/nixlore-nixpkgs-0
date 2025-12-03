From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Wed, 03 Dec 2025 17:56:52 +0000
Message-ID: <467538.rc2586104267@nixpkgs.nixlore.dev>
In-Reply-To: <467538@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#discussion_r2586104267
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -40,6 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        substituteInPlace \
> +          blake3_impl.h \
> +          blake3_dispatch.c \
> +          --replace-fail 'defined(_WIN32)' '(defined(_WIN32) || defined(__CYGWIN__))'
> +      ''
> +    else
> +      null;
> +

I think you meant to replace this with the explicit patch?
