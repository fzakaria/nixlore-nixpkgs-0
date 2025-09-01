From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Mon, 01 Sep 2025 03:33:05 +0000
Message-ID: <438728.rc2312818569@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312668579@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312668579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312818569
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -19,25 +24,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      --prefix PATH : ${lib.makeBinPath extraPackages}
> -  '';
> +  # TODO: Add nushell completion once #428168 hits unstable
> +  postInstall = ''
> +    installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/assets/tv.1
>  
> -  # TODO(@getchoo): Investigate selectively disabling some tests, or fixing them
> -  # https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3156362941

Oh yeah, I deleted it because I am investigating them right now and planned on pushing the fixes but decided just to push the review changes first.
