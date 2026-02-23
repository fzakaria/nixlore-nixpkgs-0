From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/searx: fix config file locations, modernize and harden service
Date: Mon, 23 Feb 2026 01:08:46 +0000
Message-ID: <450453.rc2838746711@nixpkgs.nixlore.dev>
In-Reply-To: <450453.patch.d78b9e46d5d6@nixpkgs.nixlore.dev>
References: <450453@nixpkgs.nixlore.dev> <450453.patch.d78b9e46d5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450453#discussion_r2838746711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -5,42 +5,41 @@
> [...]
> 
>      # write NixOS settings as JSON
>      (
>        umask 077
> -      ${pkgs.envsubst}/bin/envsubst < ${settingsFile} > settings.yml
> +      ${lib.getExe pkgs.envsubst} < ${settingsFile} > settings.yml
> +      ln -sf ${faviconsSettingsFile} favicons.toml
> +      ln -sf ${limiterSettingsFile} limiter.toml

```suggestion
  '' + (if (cfg.faviconsSettings != { }) then ''
    ln -sf ${faviconsSettingsFile} favicons.toml
  '' else ''
    rm favicons.toml
  '') + (if (cfg.limiterSettings != { }) then ''
    ln -sf ${limiterSettingsFile} limiter.toml
  '' else ''
    rm limiter.toml
  '') + ''
```
We need the if then else as otherwise removing the settings leaves the old file around now.
