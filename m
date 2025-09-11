From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Set ProtectSystem to `strict`
Date: Thu, 11 Sep 2025 11:01:53 +0000
Message-ID: <442008.rc2340185439@nixpkgs.nixlore.dev>
In-Reply-To: <442008.patch.5b0ee7f9c43a@nixpkgs.nixlore.dev>
References: <442008@nixpkgs.nixlore.dev> <442008.patch.5b0ee7f9c43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442008#discussion_r2340185439
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -349,7 +349,10 @@ in
>          ProtectKernelLogs = true;
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
> -        ProtectSystem = "full";
> +        ProtectSystem = "strict";
> +        ReadWritePaths = [
> +          cfg.stateDir
> +        ];

I believe `ReadWritePaths` list should also include `cfg.logFile`, if it is not null.
