From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attr: migrate to by-name & add darwin support
Date: Wed, 21 Jan 2026 09:13:04 +0000
Message-ID: <480409.rc2711641406@nixpkgs.nixlore.dev>
In-Reply-To: <480409.patch.5640d3eb1e18@nixpkgs.nixlore.dev>
References: <480409@nixpkgs.nixlore.dev> <480409.patch.5640d3eb1e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480409#discussion_r2711641406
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

Do you think it'd be possible to make the patches compatible with both Linux & Darwin? Since this PR already triggers stdenv rebuild, applying these patches unconditionally helps Linux users check the patches at least apply.
