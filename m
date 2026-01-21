From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attr: migrate to by-name & add darwin support
Date: Wed, 21 Jan 2026 11:08:14 +0000
Message-ID: <480409.rc2712083535@nixpkgs.nixlore.dev>
In-Reply-To: <480409.rc2711641406@nixpkgs.nixlore.dev>
References: <480409@nixpkgs.nixlore.dev> <480409.rc2711641406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480409#discussion_r2712083535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attr/package.nix b/pkgs/by-name/at/attr/package.nix
> @@ -27,9 +28,19 @@ stdenv.mkDerivation rec {
> [...]
> +    gettext
> +  ];
>  
> -  patches = [ ./musl.patch ];
> +  patches = [
> +    ./musl.patch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

Which also made me wonder: What is your motivation with this PR?
