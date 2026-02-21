From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 16:03:44 +0000
Message-ID: <492805.rc2836314669@nixpkgs.nixlore.dev>
In-Reply-To: <492805.rc2836286489@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev> <492805.rc2836286489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805#discussion_r2836314669
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
> @@ -7,22 +7,41 @@
> [...]
> -    hash = "sha256-gdYwgHNnkvayd7GK9H8AZHeKL589hU6MN9DXiUkSU3A=";
> +    rev = "2c9f7926d2da41324e9f56355be314a5c76fe022";
> +    hash = "sha256-SqFEtz4X9ZbzA4hEgHLDIqhQE0kuB6ht5i1gyFeEHyM=";
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  nativeBuildInputs = with pkgs; [

Sorry, probably should've been more specific with my description. It might be easier to see with an example: see https://github.com/NixOS/nixpkgs/blob/0edc79c18bed6a284a07aea463ef0ad04ae5aacd/pkgs/by-name/ha/haruna/package.nix for a random package that uses much of this same Qt functionality. The list at the top of the file makes symbols available to your derivation, but you still need the `nativeBuildInputs` and `buildInputs` list.

To make sure it builds locally (since you shouldn't just rely on CI, which takes minutes for eval and often days for an actual build), you can just run `nix-build -A kara` from the root of your local Nixpkgs clone. The derivation you have here does not build.
