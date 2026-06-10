From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: add option to enable numlock at boot
Date: Wed, 10 Jun 2026 22:16:32 +0000
Message-ID: <495090.rc3391879909@nixpkgs.nixlore.dev>
In-Reply-To: <495090.rc3391818828@nixpkgs.nixlore.dev>
References: <495090@nixpkgs.nixlore.dev> <495090.rc3391818828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495090#discussion_r3391879909
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
> @@ -67,6 +67,9 @@ let
>          ${xcfg.displayManager.setupCommands}
>        ''}
>      ''}
> +    ${optionalString cfg.autoNumlock ''
> +      greeter-setup-script=${pkgs.numlockx}/bin/numlockx on
> +    ''}
>      ${cfg.extraSeatDefaults}

Sure? But I still think there's value in having it as a separate option, it's easier to use and you don't have to look up documentation on what settings to put.
