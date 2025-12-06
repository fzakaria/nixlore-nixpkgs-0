From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: fix hardcoded source path
Date: Sat, 06 Dec 2025 15:28:37 +0000
Message-ID: <468444.rc2595026254@nixpkgs.nixlore.dev>
In-Reply-To: <468444.rc2594978061@nixpkgs.nixlore.dev>
References: <468444@nixpkgs.nixlore.dev> <468444.rc2594978061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468444#discussion_r2595026254
X-GitHub-Login: Aleksanaa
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

Yeah, having it as a standalone package would make maintenance much easier. For `flux`, even if it's dropped now, you can't take that name anytime soon. `libflux` would be fine.
