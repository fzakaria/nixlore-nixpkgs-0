From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jump: add shell completion for bash, zsh, fish
Date: Sun, 10 Aug 2025 07:30:54 +0000
Message-ID: <432450.rc2265155274@nixpkgs.nixlore.dev>
In-Reply-To: <432450.patch.cd4aef9809d1@nixpkgs.nixlore.dev>
References: <432450@nixpkgs.nixlore.dev> <432450.patch.cd4aef9809d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432450#discussion_r2265155274
X-GitHub-Login: Frontear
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

I believe we generally prefer to use the `writableTmpDirAsHomeHook` in `nativeBuildInputs` instead of this.
