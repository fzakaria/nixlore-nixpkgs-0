From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:17:01 +0000
Message-ID: <545183.rc3757445666@nixpkgs.nixlore.dev>
In-Reply-To: <545183.rc3757392182@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.rc3757392182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757445666
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pumpkin-mc.nix b/nixos/modules/services/games/pumpkin-mc.nix
> @@ -0,0 +1,1046 @@
> [...]
> +      + lib.optionalString (cfg.rcon.passwordFile != null) ''
> +        RCON_PASSWORD="$(cat ${lib.escapeShellArg cfg.rcon.passwordFile})" ${lib.getExe' pkgs.gawk "awk"} -i inplace '
> +          /^\[networking\.rcon\]/ { print; print "password = \"" ENVIRON["RCON_PASSWORD"] "\""; next }
> +          { print }
> +        ' pumpkin.toml
> +      ''
> +      + lib.optionalString (cfg.proxy.velocity.secretFile != null) ''
> +        VELOCITY_SECRET="$(cat ${lib.escapeShellArg cfg.proxy.velocity.secretFile})" ${lib.getExe' pkgs.gawk "awk"} -i inplace '

It's really not great we have to dump raw values into copies of the config either

https://github.com/Pumpkin-MC/Pumpkin/issues/2516

We should consider adopting this patch, then we can just point to the secret files
https://github.com/Pumpkin-MC/Pumpkin/pull/2554
