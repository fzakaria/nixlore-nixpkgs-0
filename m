From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tlp-pd: init at 1.9.0
Date: Thu, 01 Jan 2026 15:09:11 +0000
Message-ID: <475894.rc2656419887@nixpkgs.nixlore.dev>
In-Reply-To: <475894.rc2656414841@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev> <475894.rc2656414841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894#discussion_r2656419887
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
> @@ -112,7 +138,11 @@ in
>        # use native tlp instead because it can also differentiate between AC/BAT
>        services.cpufreq.enable = false;
>  
> -      packages = [ cfg.package ];
> +      packages = [
> +        cfg.package
> +      ]
> +      ++ lib.optionals cfg.pd.enable [ cfg.pd.package ];

This pattern is not encouraged (but not very discouraged at the same time) because it's not very explicit that the result is a list
