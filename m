From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagemagick: fix cross compile
Date: Thu, 29 Jan 2026 12:18:01 +0000
Message-ID: <474586.rc2741358226@nixpkgs.nixlore.dev>
In-Reply-To: <474586.patch.624d04074e6e@nixpkgs.nixlore.dev>
References: <474586@nixpkgs.nixlore.dev> <474586.patch.624d04074e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474586#discussion_r2741358226
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
> @@ -1,27 +1,29 @@
> [...]
> +  depsBuildBuild = [ pkg-config ];
> +
>    nativeBuildInputs = [ pkg-config ];
> +
>    buildInputs = [ pcre2 ];
>  
> -  meta = {
> +  meta = with lib; {

this is an antipattern, keeping it like it was would be better.
