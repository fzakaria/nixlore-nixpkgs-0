From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Mon, 21 Jul 2025 14:32:14 +0000
Message-ID: <426878.rc2219406159@nixpkgs.nixlore.dev>
In-Reply-To: <426878.rc2219379434@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev> <426878.rc2219379434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#discussion_r2219406159
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -83,9 +82,9 @@ let
>  
>    unpacked = stdenv.mkDerivation {
>      pname = "zoom";
> -    version = versions.${system} or throwSystem;
> +    version = versions.${system} or "";
>  
> -    src = srcs.${system} or throwSystem;
> +    src = srcs.${system};

We could keep that, yes. I just felt it was kind of pointless, because the user basically already *had* the same error message and opted to ignore it.

Your call, as the maintainers, which way you'd prefer.
