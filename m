From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: modernize
Date: Mon, 07 Dec 2026 18:19:00 +0000
Message-ID: <598832.rc4829984509@nixpkgs.nixlore.dev>
In-Reply-To: <598832.rc4829674018@nixpkgs.nixlore.dev>
References: <598832@nixpkgs.nixlore.dev> <598832.rc4829674018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598832#discussion_r4829984509
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duperemove/package.nix b/pkgs/by-name/du/duperemove/package.nix
> @@ -42,18 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      xxhash
>    ];
>  
> -  makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> -    "VERSION=v${finalAttrs.version}"
> -  ];
> +  env = {

I've always used it as it allows for less string interpolation and ensures that env vars are properly set everywhere, but if you don't want this change I can revert it.
