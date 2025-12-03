From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Wed, 03 Dec 2025 03:19:51 +0000
Message-ID: <455933.rc2583488649@nixpkgs.nixlore.dev>
In-Reply-To: <455933.rc2579947141@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev> <455933.rc2579947141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#discussion_r2583488649
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,30 +8,41 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    bashInteractive
> +    makeWrapper
> +    pandoc
> +    jujutsu

`jujutsu` is called during `make install` while building the documentation:

https://github.com/tim-janik/jj-fzf/blob/v0.34.0/Makefile.mk#L45
