From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: re-enable tests on x86_64-linux
Date: Mon, 18 Aug 2025 15:36:58 +0000
Message-ID: <434740.rc2282767884@nixpkgs.nixlore.dev>
In-Reply-To: <434740.rc2282765703@nixpkgs.nixlore.dev>
References: <434740@nixpkgs.nixlore.dev> <434740.rc2282765703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434740#discussion_r2282767884
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -131,11 +140,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    python3.pkgs.svgwrite
>      python3.pkgs.virtualenv
>    ];
>  
> -  # some tests fail on linux and hang on darwin
> -  doCheck = false;
> +  # some tests fail on aarch64-linux and hang on darwin
> +  doCheck = stdenv.isx86_64;

Yeah, I need to add a isLinux too. Will update.
