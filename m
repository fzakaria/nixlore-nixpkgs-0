From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] roboto*: use installFonts
Date: Thu, 05 Mar 2026 06:48:23 +0000
Message-ID: <496792.rc2888002666@nixpkgs.nixlore.dev>
In-Reply-To: <496792.patch.ac93b65a4f27@nixpkgs.nixlore.dev>
References: <496792@nixpkgs.nixlore.dev> <496792.patch.ac93b65a4f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496792#discussion_r2888002666
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roboto-flex/package.nix b/pkgs/by-name/ro/roboto-flex/package.nix
> @@ -2,25 +2,21 @@
> [...]
> -    stripRoot = false;
> +    url = "https://github.com/googlefonts/roboto-flex/releases/download/${finalAttrs.version}/roboto-flex-fonts.zip";
>      hash = "sha256-p8BvE4f6zQLygl49hzYTXXVQFZEJjrlfUvjNW+miar4=";
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  preInstall = "cd roboto-flex-fonts/fonts";

We use `sourceRoot` for this.

```suggestion
  sourceRoot = "${finalAttrs.src.name}/roboto-flex-fonts/fonts";
```
