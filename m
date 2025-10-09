From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yggdrasil-jumper: 0.3.1 -> 0.4.1, update module
Date: Thu, 09 Oct 2025 00:50:27 +0000
Message-ID: <441480.rc2415311737@nixpkgs.nixlore.dev>
In-Reply-To: <441480.patch.893bc2af5d8c@nixpkgs.nixlore.dev>
References: <441480@nixpkgs.nixlore.dev> <441480.patch.893bc2af5d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441480#discussion_r2415311737
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil-jumper.nix b/nixos/modules/services/networking/yggdrasil-jumper.nix
> @@ -114,10 +126,22 @@ in
>      let
>        cfg = config.services.yggdrasil-jumper;
>  
> +      wg = cfg.detectWireguard && (cfg.settings ? wireguard) && cfg.settings.wireguard;
> +      wgExtraPkgs = ifEnable wg (

`ifEnable` is deprecated, maybe you could replace it with `lib.optionals` since this always returns a list?
