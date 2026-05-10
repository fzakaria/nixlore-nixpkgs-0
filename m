From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: fix app wmclass
Date: Sun, 10 May 2026 20:08:29 +0000
Message-ID: <516171.rc3215444403@nixpkgs.nixlore.dev>
In-Reply-To: <516171.patch.30aa193a563e@nixpkgs.nixlore.dev>
References: <516171@nixpkgs.nixlore.dev> <516171.patch.30aa193a563e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516171#discussion_r3215444403
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
> @@ -55,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> +    jq '.desktopName = "Legcord"' package.json > package.json.tmp
> +    mv package.json.tmp package.json

nit: a common way i've seen people do this without the `tmp` file + `mv` is to use `sponge` from `moreutils`, but i have no preference in the matter

```suggestion
    jq '.desktopName = "Legcord"' package.json | sponge package.json
```
