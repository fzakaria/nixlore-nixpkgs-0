From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 16 Jan 2026 15:13:07 +0000
Message-ID: <446307.rc2698900379@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2698900379
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> -      localAcquisisionFile = pkgs.writeText "local_acquisisions.yaml" ''
> -        ---
> -        ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.localConfig.acquisitions}
> -        ---
> +        ${lib.getExe' cfg.package "cscli"} -c=${"${cfg.settings.general.config_paths.config_dir}/config.yaml"} "$@"
>        '';
>  
>        scriptArray = [

Most of these calls will require internet connection, and more importantly: CAPI being available and not rate limited (this happened to me at a few occasions). I suggest allowing CAPI calls to fail or run them in a separate systemd oneshot that can be added in `After=` for the main crowdsec service. Otherwise, the service will never start even when it could technically operate without querying Hub and etc.
