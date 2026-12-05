From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrc: init at 0.64.0; nixos/modular-services: make backend switchable; nixos/modular-services: add OpenRC consumer; nixos/tests: added openrc
Date: Sat, 05 Dec 2026 22:28:16 +0000
Message-ID: <597017.rc4813720716@nixpkgs.nixlore.dev>
In-Reply-To: <597017.rc4813325543@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev> <597017.rc4813325543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017#discussion_r4813720716
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -76,6 +76,12 @@ in
> [...]
>    # First half of the magic: mix systemd logic into the otherwise abstract services
>    options = {
> +    system.modularServices.systemd.enable =
> +      lib.mkEnableOption "the systemd backend for modular services (`system.services`)"
> +      // {
> +        default = true;
> +      };
> +

yeah i suppose my gripes there would be for #540863 maybe
