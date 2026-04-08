From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 14:09:43 +0000
Message-ID: <507676.rc3051905061@nixpkgs.nixlore.dev>
In-Reply-To: <507676.rc3051333302@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.rc3051333302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051905061
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -231,7 +231,7 @@ let
>      "factory-reset.target.wants"
>    ];
>  
> -  proxy_env = config.networking.proxy.envVars;
> +  proxy_env = config.networking.proxy.envVars or { };

Eventually yes, they are already being added to the session variables. Anyway, I'm just leaving notes, I'm not asking to implement stuff right away.
