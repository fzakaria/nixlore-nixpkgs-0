From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: add comments for patch
Date: Thu, 11 Dec 2025 18:48:57 +0000
Message-ID: <469879.rc2611695452@nixpkgs.nixlore.dev>
In-Reply-To: <469879.patch.e78df918301c@nixpkgs.nixlore.dev>
References: <469879@nixpkgs.nixlore.dev> <469879.patch.e78df918301c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469879#discussion_r2611695452
X-GitHub-Login: dasj19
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

How about removing the patch altogether and using "substituteInPlace" to do the replacement. The comments can be kept, maybe adjusted a bit.

The reasoning is that the patch does only one change and that can be easily done with "substituteInPlace".
