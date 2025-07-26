From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeromq: Fix cross-compilation
Date: Sat, 26 Jul 2025 16:56:20 +0000
Message-ID: <428281.rc2233101192@nixpkgs.nixlore.dev>
In-Reply-To: <428281.rc2232789528@nixpkgs.nixlore.dev>
References: <428281@nixpkgs.nixlore.dev> <428281.rc2232789528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428281#discussion_r2233101192
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeromq/package.nix b/pkgs/by-name/ze/zeromq/package.nix
> @@ -25,10 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-q2h5y0Asad+fGB9haO4Vg7a1ffO2JSb7czzlhmT3VmI=";
>    };
>  
> +  # Use proper STREQUAL instead of EQUAL to compare strings
> +  # See: https://github.com/zeromq/libzmq/pull/4711
> +  patches = [ ./cacheline_undefined.patch ];

Requested new version upstream https://github.com/zeromq/libzmq/issues/4810
