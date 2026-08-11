From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:08:18 +0000
Message-ID: <545183.rc3757392182@nixpkgs.nixlore.dev>
In-Reply-To: <545183.r4905529319@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.r4905529319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757392182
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

if you can manage secrets via systemd `LoadCredential` you'll have guaranteed access to the files for the dynamic user.

Maybe look at authelia for an example
