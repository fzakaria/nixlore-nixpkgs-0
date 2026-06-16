From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: add showDelay option
Date: Tue, 16 Jun 2026 23:13:06 +0000
Message-ID: <532392.rc3424557549@nixpkgs.nixlore.dev>
In-Reply-To: <532392.patch.044b1b8fea44@nixpkgs.nixlore.dev>
References: <532392@nixpkgs.nixlore.dev> <532392.patch.044b1b8fea44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532392#discussion_r3424557549
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -68,7 +68,7 @@ let
>  
>    configFile = pkgs.writeText "plymouthd.conf" ''
>      [Daemon]
> -    ShowDelay=0
> +    ShowDelay=${cfg.showDelay}

Have you tested this? I think this will throw, since the option has a numeric type and you are not using `toString`.
