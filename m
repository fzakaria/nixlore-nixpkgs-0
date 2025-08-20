From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryubing: fix filepicker crash
Date: Wed, 20 Aug 2025 08:17:19 +0000
Message-ID: <435043.rc2287369052@nixpkgs.nixlore.dev>
In-Reply-To: <435043.patch.e25f924179b7@nixpkgs.nixlore.dev>
References: <435043@nixpkgs.nixlore.dev> <435043.patch.e25f924179b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435043#discussion_r2287369052
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
> @@ -40,10 +42,14 @@ buildDotnetModule rec {
> [...]
> -    darwin.sigtool
> -  ];
> +  nativeBuildInputs =
> +    lib.optional stdenv.hostPlatform.isDarwin [
> +      cctools
> +      darwin.sigtool
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isLinux [

Sorry for the nit but if you could put the linux deps first that'd be appreciated just to keep consistency across packages

* generic deps
* linux deps
* darwin deps
* etc

:rocket:
