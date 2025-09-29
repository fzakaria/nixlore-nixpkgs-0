From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: prune dev dependencies
Date: Mon, 29 Sep 2025 06:53:00 +0000
Message-ID: <446728.rc2386881174@nixpkgs.nixlore.dev>
In-Reply-To: <446728.patch.c9355119add6@nixpkgs.nixlore.dev>
References: <446728@nixpkgs.nixlore.dev> <446728.patch.c9355119add6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446728#discussion_r2386881174
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
> @@ -37,6 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    preInstall = ''
> +    # the mv commands are workaround for https://github.com/pnpm/pnpm/issues/8307
> +    mv packages packages.dontpruneme
> +    CI=true pnpm prune --prod
> +    find packages.dontprune/**/node_modules -xtype l -delete

This is a typo right?
```suggestion
    find packages.dontpruneme/**/node_modules -xtype l -delete
```
