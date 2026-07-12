From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli 2.44.0 fix for build artifacts
Date: Sun, 12 Jul 2026 20:12:16 +0000
Message-ID: <540416.rc3567036271@nixpkgs.nixlore.dev>
In-Reply-To: <540416.patch.d7efcc99aa06@nixpkgs.nixlore.dev>
References: <540416@nixpkgs.nixlore.dev> <540416.patch.d7efcc99aa06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540416#discussion_r3567036271
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spicetify-cli/package.nix b/pkgs/by-name/sp/spicetify-cli/package.nix
> @@ -28,6 +30,17 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  nativeBuildInputs = [
> +    nodejs
> +    esbuild
> +  ];
> +
> +  postBuild = ''
> +    esbuild $src/src/jsHelper/spicetifyWrapper/index.js \

```suggestion
    esbuild ./src/jsHelper/spicetifyWrapper/index.js \
```

This will allow `patches` to be properly applied to this file
