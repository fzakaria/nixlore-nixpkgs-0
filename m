From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haunt: adopt unmaintained package
Date: Mon, 21 Jul 2025 02:31:01 +0000
Message-ID: <426709.rc2218084872@nixpkgs.nixlore.dev>
In-Reply-To: <426709.rc2218070369@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev> <426709.rc2218070369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709#discussion_r2218084872
X-GitHub-Login: Aleksanaa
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

That was a wrong one because of the `doCheck'` workaround here. @getchoo
