From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: components system -> stdenv.hostPlatform.system
Date: Thu, 13 Nov 2025 12:15:51 +0000
Message-ID: <461143.rc2523238415@nixpkgs.nixlore.dev>
In-Reply-To: <461143.patch.bb228f39298b@nixpkgs.nixlore.dev>
References: <461143@nixpkgs.nixlore.dev> <461143.patch.bb228f39298b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461143#discussion_r2523238415
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-sdk/components.nix b/pkgs/by-name/go/google-cloud-sdk/components.nix
> @@ -125,7 +124,9 @@ let
>      };
>  
>    # Filter out dependencies not supported by current system
> -  filterForSystem = builtins.filter (drv: builtins.elem system drv.meta.platforms);
> +  filterForSystem = builtins.filter (
> +    drv: builtins.elem stdenv.hostPlatform.system drv.meta.platforms

```suggestion
    drv: lib.meta.availableOn stdenv.hostPlatform drv
```
