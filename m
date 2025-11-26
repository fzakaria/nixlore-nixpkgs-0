From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylance-cli: 0.7.1 -> 0.7.4, add version test
Date: Wed, 26 Nov 2025 10:40:12 +0000
Message-ID: <464612.rc2564471141@nixpkgs.nixlore.dev>
In-Reply-To: <464612.rc2564327665@nixpkgs.nixlore.dev>
References: <464612@nixpkgs.nixlore.dev> <464612.rc2564327665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464612#discussion_r2564471141
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylance-cli/package.nix b/pkgs/by-name/st/stylance-cli/package.nix
> @@ -2,17 +2,26 @@
>    lib,
>    rustPlatform,
>    fetchCrate,
> +  testers,
>  }:
> -rustPlatform.buildRustPackage rec {
> +let
>    pname = "stylance-cli";

Didn't notice you are using `fetchCrate`. Then you can set `pname` and inherit `version` from `finalAttrs`.
