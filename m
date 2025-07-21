From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Mon, 21 Jul 2025 14:22:13 +0000
Message-ID: <426878.rc2219379434@nixpkgs.nixlore.dev>
In-Reply-To: <426878.patch.4d3f28abcefa@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev> <426878.patch.4d3f28abcefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#discussion_r2219379434
X-GitHub-Login: Yarny0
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

Can we keep `throwSystem` here?  If someone uses `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` to force building for another system, the error message "unsupported system" is still more useful than "attribute '${SYSTEM}' missing".

...unless this hamstrings the purpose of this pull request in some way.
