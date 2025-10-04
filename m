From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 07:57:28 +0000
Message-ID: <448238.rc2403839517@nixpkgs.nixlore.dev>
In-Reply-To: <448238.patch.c78079059a3e@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev> <448238.patch.c78079059a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#discussion_r2403839517
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -147,6 +147,19 @@ in
> [...]
>  
> +    settingsFile = mkOption {
> +      default = null;
> +      description = ''
> +        JSON file with additional configuration for Immich.
> +        This file is recursively merged into the file generated from
> +        {option}`settings`.
> +        The immich user needs to have read permissions for the file.

The `LoadCredential` systemd service setting could be used to not require the file to be readable by the `immich` user:
`LoadCredential=SETTINGS_FILE:${cfg.settingsFile}` would make the file available to the service at `$CREDENTIALS_DIRECTORY/SETTINGS_FILE` and would work even if the file is only readable by `root` for example
