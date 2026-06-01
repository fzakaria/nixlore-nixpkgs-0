From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rshim-user-space: 2.6.6 -> 2.7.3
Date: Mon, 01 Jun 2026 10:00:08 +0000
Message-ID: <526668.rc3333246059@nixpkgs.nixlore.dev>
In-Reply-To: <526668.rc3332921868@nixpkgs.nixlore.dev>
References: <526668@nixpkgs.nixlore.dev> <526668.rc3332921868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526668#discussion_r3333246059
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
> @@ -42,30 +43,50 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    strictDeps = true;
>  
>    preConfigure = "./bootstrap.sh";
>  
>    installPhase = ''
> -    mkdir -p "$out"/bin
> -    cp -a src/rshim "$out"/bin/
> +    mkdir -p "$out"/sbin

I've seen that nix unifies this to bin regardless of what I'm doing here. I'll switch back to bin. sbin only mirrors the upstream packaging behavior.
