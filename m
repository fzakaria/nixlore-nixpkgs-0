From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Wed, 17 Jun 2026 12:15:55 +0000
Message-ID: <453557.rc3428013160@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ce6be70e00bf@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ce6be70e00bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3428013160
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/account-utils.nix b/nixos/modules/security/account-utils.nix
> @@ -0,0 +1,78 @@
> [...]
> +        (toString (
> +          [
> +            "${lib.getLib cfg.package}/libexec/pwupdd"
> +          ]
> +          ++ cfg.extraArgs
> +        ))
> +      ];
> +      services."pwaccessd@".serviceConfig.ExecStart = [

The account-utils package ships a non-templated `pwaccessd.service` unit (the socket has `Accept = no`). So we should drop the `@` here.
