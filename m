From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcaselector: add desktop entry and icon
Date: Tue, 04 Aug 2026 18:35:47 +0000
Message-ID: <547481.rc3715214250@nixpkgs.nixlore.dev>
In-Reply-To: <547481.patch.5c0a359b3b57@nixpkgs.nixlore.dev>
References: <547481@nixpkgs.nixlore.dev> <547481.patch.5c0a359b3b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547481#discussion_r3715214250
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcaselector/package.nix b/pkgs/by-name/mc/mcaselector/package.nix
> @@ -3,17 +3,26 @@
> [...]
> +  version = "2.8";
> +
>    jre' = jre.override {
>      enableJavaFX = true;
>    };
> +
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/Querz/mcaselector/${version}/installer/linux/icon.png";

nit, there is a non zero chance that GitHub might have pre-signed CDN URLs at some point. The following link will be more "stable" as it will follow redirects:


```suggestion
    url = "https://github.com/Querz/mcaselector/raw/${version}/installer/linux/icon.png";
```
