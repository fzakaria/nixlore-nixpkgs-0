From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alloy: add checkConfig option
Date: Sun, 22 Nov 2026 19:45:57 +0000
Message-ID: <591247.rc4659690097@nixpkgs.nixlore.dev>
In-Reply-To: <591247.rc4658349477@nixpkgs.nixlore.dev>
References: <591247@nixpkgs.nixlore.dev> <591247.rc4658349477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591247#discussion_r4659690097
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/alloy.nix b/nixos/modules/services/monitoring/alloy.nix
> @@ -48,6 +88,24 @@ in
>        '';
>      };
>  
> +    checkConfig = lib.mkOption {
> +      type = lib.types.bool;
> +      default = pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform;

Done. I forgot that stdenv already handles this automatically via splicing, so we don't have to do anything special.
