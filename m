From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add kmscon support
Date: Mon, 21 Sep 2026 02:58:29 +0000
Message-ID: <565314.rc4058987413@nixpkgs.nixlore.dev>
In-Reply-To: <565314.patch.a8fbcbf47f91@nixpkgs.nixlore.dev>
References: <565314@nixpkgs.nixlore.dev> <565314.patch.a8fbcbf47f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565314#discussion_r4058987413
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -60,11 +61,21 @@ let
>  
>    cfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
>  
> +  lyCommand = "${lib.getExe ly}${lib.optionalString cfg.useKmscon " --use-kmscon-vt"}";
> +
> +  displayManagerCommand =
> +    if cfg.useKmscon then
> +      "exec ${lib.getExe kmscon} --vt=tty${toString finalConfig.tty} --no-switchvt --no-libseat --login -- ${lyCommand}"

Can we move these additional arguments into lyCommand with the optionalString instead?
And why exec here? Does it replace the displayManager? Is it really a good idea?

The kmscon should be read from kmscon.package instead if enabled.
