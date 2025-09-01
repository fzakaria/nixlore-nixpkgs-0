From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: fix cross-compilation by using host python
Date: Mon, 01 Sep 2025 21:31:31 +0000
Message-ID: <431462.rc2314586153@nixpkgs.nixlore.dev>
In-Reply-To: <431462.patch.4ccc7c3197c6@nixpkgs.nixlore.dev>
References: <431462@nixpkgs.nixlore.dev> <431462.patch.4ccc7c3197c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431462#discussion_r2314586153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -51,10 +50,12 @@ stdenv.mkDerivation rec {
>      rev = version;
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    python3
> +  ];

Can we set strictDeps to persist this through future updates?
