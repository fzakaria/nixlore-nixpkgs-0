From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 10:16:27 +0000
Message-ID: <453173.rc2442017117@nixpkgs.nixlore.dev>
In-Reply-To: <453173.rc2441999204@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev> <453173.rc2441999204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#discussion_r2442017117
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -73,10 +79,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cmakeFlags = [
>      "-DENABLE_SYSTEM_LUA=ON"
> +  ]
> +  ++ lib.optional enableDevel [
> +    "-DBINARY_SUFFIX=-devel"
>    ];
>  
> +  patchPhase = lib.optionalString enableDevel ''

Additionally, I'd then change this to:

```suggestion
  patchPhase = lib.optionalString (suffix != "") ''
```
