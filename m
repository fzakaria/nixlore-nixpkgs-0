From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: fix hardcoded source path
Date: Sat, 06 Dec 2025 15:01:13 +0000
Message-ID: <468444.rc2594984123@nixpkgs.nixlore.dev>
In-Reply-To: <468444.rc2594978061@nixpkgs.nixlore.dev>
References: <468444@nixpkgs.nixlore.dev> <468444.rc2594978061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468444#discussion_r2594984123
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -30,7 +30,7 @@ let
>      hash = "sha256-aC+GYMaxYKkY9GMaeRx22hQ3xi3kfWpaTLC9ajqOaAA=";
>    };
>  
> -  flux = rustPlatform.buildRustPackage {
> +  flux = rustPlatform.buildRustPackage (finalAttrs: {

hmm maybe we could name this package `libflux` so it doesn't conflict with this `flux` package from 2013? I do see some examples like this like `libffi` or `libutil` though im not sure if that's a best practice
