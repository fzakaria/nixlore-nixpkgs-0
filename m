From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haunt: adopt unmaintained package
Date: Mon, 21 Jul 2025 02:10:50 +0000
Message-ID: <426709.rc2218074502@nixpkgs.nixlore.dev>
In-Reply-To: <426709.rc2218070369@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev> <426709.rc2218070369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709#discussion_r2218074502
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
> @@ -32,8 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
>      guile-reader
>    ];
>  
> -  # Test suite is non-deterministic in later versions
> -  doCheck = false;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Has this changed for cross-compilation? I remember having a reviewer point this out? https://github.com/NixOS/nixpkgs/blob/3543be6dcb2859ec8da6deb91f12b0e7eb7d7ca0/pkgs/stdenv/generic/make-derivation.nix#L322-L325

From here: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938424151
