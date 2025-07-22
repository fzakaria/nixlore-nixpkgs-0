From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Tue, 22 Jul 2025 17:54:58 +0000
Message-ID: <426878.rc2223379016@nixpkgs.nixlore.dev>
In-Reply-To: <426878.rc2217755149@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev> <426878.rc2217755149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#discussion_r2223379016
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -237,13 +234,17 @@ let
> [...]
>    # and also bind-mount its `/opt` directory.
>    # This should assist Zoom in finding all its
>    # files in the places where it expects them to be.
> -  packages.x86_64-linux = buildFHSEnv {
> +  buildFHSEnv {
>      pname = "zoom"; # Will also be the program's name!
> -    version = versions.${system} or throwSystem;
> +    version = versions.${system} or "";

I'm going to adopt #293422 and make this assertion look good.
