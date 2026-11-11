From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Wed, 11 Nov 2026 13:54:01 +0000
Message-ID: <586418.rc4538729401@nixpkgs.nixlore.dev>
In-Reply-To: <586418.rc4531951130@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev> <586418.rc4531951130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#discussion_r4538729401
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -40,6 +40,11 @@ buildGoModule (finalAttrs: {
>  
>    subPackages = [ "cmd/stash" ];
>  
> +  preConfigure = ''
> +    # This should fix the error Message "failed to create modcache index dir: mkdir /homeless-shelter: permission denied"
> +    export HOME=$(mktemp -d)

Thanks for the hint, i included it now :)
