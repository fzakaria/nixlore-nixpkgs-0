From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: remove Madouura
Date: Wed, 22 Oct 2025 23:37:48 +0000
Message-ID: <442867.rc2453585248@nixpkgs.nixlore.dev>
In-Reply-To: <442867.patch.982ede410897@nixpkgs.nixlore.dev>
References: <442867@nixpkgs.nixlore.dev> <442867.patch.982ede410897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442867#discussion_r2453585248
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -133,5 +133,7 @@ with lib;
>      ] "Zeronet will log by default in /var/lib/zeronet")
>    ];
>  
> -  meta.maintainers = with maintainers; [ Madouura ];
> +  meta = {
> +    inherit (pkgs.zeronet) maintainers;

```suggestion
    inherit (pkgs.zeronet.meta) maintainers;
```

This broke eval for `config.meta.maintainers`.

Fix: https://github.com/NixOS/nixpkgs/pull/454713
