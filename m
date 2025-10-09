From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yggdrasil-jumper: 0.3.1 -> 0.4.1, update module
Date: Thu, 09 Oct 2025 18:51:15 +0000
Message-ID: <441480.rc2417688188@nixpkgs.nixlore.dev>
In-Reply-To: <441480.rc2415311737@nixpkgs.nixlore.dev>
References: <441480@nixpkgs.nixlore.dev> <441480.rc2415311737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441480#discussion_r2417688188
X-GitHub-Login: one-d-wide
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

Fixed. Thanks!

P.S. I also squashed the formatting commit, since it essentially touches the same lines.
