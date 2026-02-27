From: "alliumm" <alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/searx: fix config file locations, modernize and harden service
Date: Fri, 27 Feb 2026 21:28:22 +0000
Message-ID: <450453.rc2866277137@nixpkgs.nixlore.dev>
In-Reply-To: <450453.rc2838736866@nixpkgs.nixlore.dev>
References: <450453@nixpkgs.nixlore.dev> <450453.rc2838736866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450453#discussion_r2866277137
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -5,42 +5,41 @@
> [...]
>      cd ${runDir}
> 
>      # write NixOS settings as JSON
>      (
>        umask 077
> -      ${pkgs.envsubst}/bin/envsubst < ${settingsFile} > settings.yml
> +      ${lib.getExe pkgs.envsubst} < ${settingsFile} > settings.yml
> +      ln -sf ${faviconsSettingsFile} favicons.toml

Would string interpolation be acceptable here?
