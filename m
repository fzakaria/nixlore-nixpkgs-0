From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jump: add shell completion for bash, zsh, fish
Date: Sun, 10 Aug 2025 08:12:54 +0000
Message-ID: <432450.rc2265170125@nixpkgs.nixlore.dev>
In-Reply-To: <432450.rc2265155274@nixpkgs.nixlore.dev>
References: <432450@nixpkgs.nixlore.dev> <432450.rc2265155274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432450#discussion_r2265170125
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jump/package.nix b/pkgs/by-name/ju/jump/package.nix
> @@ -27,6 +26,15 @@ buildGoModule rec {
>  
>    postInstall = ''
>      installManPage man/j.1 man/jump.1
> +
> +    # need to set a home because jump always reads from the directory even
> +    # when the subcommand doesn't need it
> +    export HOME=$(mktemp -d)

Thanks, I had tried finding something like this, but didn't use the right terms. Although I had to give it a few tries and look for examples in other packages to understand how to use it still.
