From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tlp-pd: init at 1.9.0
Date: Thu, 01 Jan 2026 15:03:09 +0000
Message-ID: <475894.rc2656414940@nixpkgs.nixlore.dev>
In-Reply-To: <475894.patch.7d1c0d753d91@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev> <475894.patch.7d1c0d753d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894#discussion_r2656414940
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
> @@ -90,7 +113,10 @@ in
>          "${cfg.package}/lib/NetworkManager/dispatcher.d/99tlp-rdw-nm";
>      };
>  
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = [
> +      cfg.package
> +    ]
> +    ++ lib.optionals cfg.pd.enable [ cfg.pd.package ];

```suggestion
    ++ lib.optional cfg.pd.enable cfg.pd.package;
```
