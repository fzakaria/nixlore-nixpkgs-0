From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: use 'LoadCredential'
Date: Thu, 13 Nov 2025 19:26:23 +0000
Message-ID: <460309.rc2524673713@nixpkgs.nixlore.dev>
In-Reply-To: <460309.rc2509852161@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev> <460309.rc2509852161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309#discussion_r2524673713
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -47,14 +50,7 @@ in
> [...]
> -
> -        To avoid permission issues, secrets should be provided via systemd's credential mechanism:
> -
> -        ```nix
> -        systemd.services.recyclarr.serviceConfig.LoadCredential = [
> -          "radarr-api_key:''${config.sops.secrets.radarr-api_key.path}"
> -        ];
> +        The configuration is processed using [utils.genJqSecretsReplacement](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L232-L331) to handle secret substitution.

I guess we could permalink, but then it would pretty soon point to an outdated file... Since there is no documentation generated for utils.nix, I think we can't do anything to really fix this
