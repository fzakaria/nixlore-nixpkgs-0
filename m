From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: add comments for patch
Date: Fri, 12 Dec 2025 12:28:23 +0000
Message-ID: <469879.rc2614050081@nixpkgs.nixlore.dev>
In-Reply-To: <469879.rc2611695452@nixpkgs.nixlore.dev>
References: <469879@nixpkgs.nixlore.dev> <469879.rc2611695452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469879#discussion_r2614050081
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
> @@ -24,7 +24,12 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  patches = [ ./no-install-statedir.patch ];
> +  patches = [
> +    # Skip trying to create install directories:
> +    # 1. We already have them
> +    # 2. This installer is trying to create /var/cache
> +    ./no-install-statedir.patch

This will cause a mass-rebuild, TBH it seems a bit wasteful for something like this. I will add a comment that when this patch breaks it should be replaced with a `substituteInPlace`.
